package com.cscats.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.cscats.common.BusinessException;
import com.cscats.common.ResultCode;
import com.cscats.entity.Competition;
import com.cscats.entity.Favorite;
import com.cscats.enums.SignupStatus;
import com.cscats.mapper.CompetitionMapper;
import com.cscats.mapper.FavoriteMapper;
import com.cscats.service.FavoriteService;
import com.cscats.vo.FavoriteItemVO;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Map;

/**
 * 竞赛收藏实现
 */
@Service
public class FavoriteServiceImpl implements FavoriteService {

    private final FavoriteMapper favoriteMapper;
    private final CompetitionMapper competitionMapper;

    public FavoriteServiceImpl(FavoriteMapper favoriteMapper, CompetitionMapper competitionMapper) {
        this.favoriteMapper = favoriteMapper;
        this.competitionMapper = competitionMapper;
    }

    @Override
    public List<FavoriteItemVO> list(Long userId) {
        List<Favorite> favorites = favoriteMapper.selectList(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .orderByDesc(Favorite::getId));
        List<FavoriteItemVO> result = new ArrayList<>(favorites.size());
        if (favorites.isEmpty()) {
            return result;
        }

        LinkedHashSet<Long> competitionIds = new LinkedHashSet<>();
        for (Favorite favorite : favorites) {
            competitionIds.add(favorite.getCompetitionId());
        }
        Map<Long, Competition> competitionMap = new HashMap<>();
        for (Competition competition : competitionMapper.selectBatchIds(competitionIds)) {
            if (competition.getStatus() != null && competition.getStatus() == 1) {
                competitionMap.put(competition.getId(), competition);
            }
        }

        LocalDateTime now = LocalDateTime.now();
        for (Favorite favorite : favorites) {
            Competition competition = competitionMap.get(favorite.getCompetitionId());
            if (competition == null) {
                continue;
            }
            SignupStatus signupStatus = SignupStatus.of(
                    competition.getSignupStart(), competition.getSignupEnd(),
                    competition.getContestEnd(), now);
            FavoriteItemVO vo = new FavoriteItemVO();
            vo.setCompetitionId(competition.getId());
            vo.setName(competition.getName());
            vo.setShortName(competition.getShortName());
            vo.setOrganizer(competition.getOrganizer());
            vo.setCover(competition.getCover());
            vo.setSignupStart(competition.getSignupStart());
            vo.setSignupEnd(competition.getSignupEnd());
            vo.setSignupStatus(signupStatus.name());
            vo.setSignupStatusLabel(signupStatus.getLabel());
            vo.setFavoritedAt(favorite.getCreatedAt());
            result.add(vo);
        }
        return result;
    }

    @Override
    @Transactional(rollbackFor = Exception.class)
    public void add(Long userId, Long competitionId) {
        Competition competition = requireCompetition(competitionId);
        Long exists = favoriteMapper.selectCount(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .eq(Favorite::getCompetitionId, competition.getId()));
        if (exists != null && exists > 0) {
            return;
        }
        Favorite entity = new Favorite();
        entity.setUserId(userId);
        entity.setCompetitionId(competition.getId());
        favoriteMapper.insert(entity);
    }

    @Override
    public void remove(Long userId, Long competitionId) {
        favoriteMapper.delete(new LambdaQueryWrapper<Favorite>()
                .eq(Favorite::getUserId, userId)
                .eq(Favorite::getCompetitionId, competitionId));
    }

    private Competition requireCompetition(Long competitionId) {
        Competition competition = competitionId == null ? null : competitionMapper.selectById(competitionId);
        if (competition == null || competition.getStatus() == null || competition.getStatus() != 1) {
            throw new BusinessException(ResultCode.NOT_FOUND.getCode(), "竞赛不存在或已下架");
        }
        return competition;
    }
}
