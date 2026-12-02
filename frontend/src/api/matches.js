import request from '@/utils/request'

export const getMatchTeams = () => request.get('/matches/teams')

export const getMatchCompetitions = () => request.get('/matches/competitions')

export const getMatchMembers = () => request.get('/matches/members')
