package com.example.demo.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.example.demo.dto.ChannelDTO;
import com.example.demo.dto.VideoDTO;

@Mapper
public interface DashboardMapper {

    List<ChannelDTO> findAllChannels();

    List<VideoDTO> findAllVideos();

    List<ChannelDTO> findTopChannels();

    List<VideoDTO> findTopVideos();
}
