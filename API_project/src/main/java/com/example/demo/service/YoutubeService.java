package com.example.demo.service;

import java.util.List;

import org.springframework.stereotype.Service;

import lombok.RequiredArgsConstructor;

import com.example.demo.dto.ChannelDTO;
import com.example.demo.dto.VideoDTO;
import com.example.demo.mapper.DashboardMapper;

@Service
@RequiredArgsConstructor
public class YoutubeService {

    private final DashboardMapper dashboardMapper;

    public List<ChannelDTO> getChannels() {
        return dashboardMapper.findAllChannels();
    }

    public List<VideoDTO> getVideos() {
        return dashboardMapper.findAllVideos();
    }

    public List<ChannelDTO> getTopChannels() {
        return dashboardMapper.findTopChannels();
    }

    public List<VideoDTO> getTopVideos() {
        return dashboardMapper.findTopVideos();
    }
}

