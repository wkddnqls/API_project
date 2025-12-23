package com.example.demo.controller;



import lombok.RequiredArgsConstructor;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import java.text.DecimalFormat;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

import org.springframework.ui.Model;


import com.example.demo.dto.ChannelDTO;
import com.example.demo.dto.VideoDTO;
import com.example.demo.service.YoutubeService;
@Controller
@RequiredArgsConstructor
public class YoutubeController {
    private final YoutubeService youtubeService;
    @GetMapping("/dashboard")
    public String dashboard(Model model) {

        List<ChannelDTO> channels = youtubeService.getChannels();
        List<VideoDTO> videos = youtubeService.getVideos();
        List<ChannelDTO> topChannels = youtubeService.getTopChannels();
        List<VideoDTO> topVideos = youtubeService.getTopVideos();

        int totalVideos = videos.size();
        long avgViews = (long) videos.stream()
                .mapToLong(VideoDTO::getVideoViews)
                .average()
                .orElse(0);
        long totalSubscribers = channels.stream()
                .mapToLong(ChannelDTO::getChannelSubscribers)
                .sum();

        long totalViews = channels.stream()
                .mapToLong(ChannelDTO::getTotalViews)
                .sum();
        // 채널명 중복 제거
        Set<String> uniqueChannelNames = channels.stream()
                .map(ChannelDTO::getChannelName)
                .collect(Collectors.toSet());

        model.addAttribute("channels", channels);
        model.addAttribute("videos", videos);
        model.addAttribute("topChannels", topChannels);
        model.addAttribute("topVideos", topVideos);
        model.addAttribute("totalVideos", totalVideos);
        model.addAttribute("avgViews", avgViews);
        model.addAttribute("uniqueChannelNames", uniqueChannelNames);
        model.addAttribute("totalSubscribers", totalSubscribers);
        model.addAttribute("totalViews", totalViews);
        return "Youtube/Youtube_Dashboard";
    }

    @GetMapping({"/"})
    public String home() {
        return "index";
        // /WEB-INF/views/Youtube_Home.jsp
    }
}
