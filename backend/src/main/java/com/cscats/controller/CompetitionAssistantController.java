package com.cscats.controller;

import com.cscats.common.LoginUserContext;
import com.cscats.common.RequireRole;
import com.cscats.common.Result;
import com.cscats.dto.AssistantChatRequest;
import com.cscats.knowledge.CompetitionKnowledgeBase;
import com.cscats.service.CompetitionAssistantService;
import com.cscats.service.LlmChatService;
import com.cscats.service.TavilySearchService;
import com.cscats.vo.AssistantChatVO;
import com.cscats.vo.AssistantStatusVO;
import org.springframework.validation.annotation.Validated;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

import javax.servlet.http.HttpSession;

/**
 * 悬浮 AI 竞赛助手接口
 */
@RestController
@RequestMapping("/api/assistant")
@RequireRole("STUDENT")
public class CompetitionAssistantController {

    private final CompetitionAssistantService assistantService;
    private final CompetitionKnowledgeBase knowledgeBase;
    private final LlmChatService llmChatService;
    private final TavilySearchService tavilySearchService;

    public CompetitionAssistantController(CompetitionAssistantService assistantService,
                                          CompetitionKnowledgeBase knowledgeBase,
                                          LlmChatService llmChatService,
                                          TavilySearchService tavilySearchService) {
        this.assistantService = assistantService;
        this.knowledgeBase = knowledgeBase;
        this.llmChatService = llmChatService;
        this.tavilySearchService = tavilySearchService;
    }

    @GetMapping("/status")
    public Result<AssistantStatusVO> status() {
        AssistantStatusVO vo = new AssistantStatusVO();
        vo.setAiEnabled(llmChatService.isAvailable());
        vo.setWebEnabled(tavilySearchService.isAvailable());
        vo.setKnowledgeVersion(knowledgeBase.getVersion());
        vo.setKnowledgeUpdatedAt(knowledgeBase.getUpdatedAt());
        vo.setKnowledgeItemCount(knowledgeBase.all().size());
        return Result.success(vo);
    }

    @PostMapping("/chat")
    public Result<AssistantChatVO> chat(@Validated @RequestBody AssistantChatRequest request,
                                        HttpSession session) {
        return Result.success(assistantService.chat(LoginUserContext.userId(session), request));
    }
}
