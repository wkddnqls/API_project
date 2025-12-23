<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, java.text.*" %>
<%@ page import="com.example.demo.dto.ChannelDTO" %>
<%@ page import="com.example.demo.dto.VideoDTO" %>
<%
    DecimalFormat df = new DecimalFormat("#,###");
%>
<%
    List<ChannelDTO> channels = (List<ChannelDTO>) request.getAttribute("channels");
    List<VideoDTO> videos = (List<VideoDTO>) request.getAttribute("videos");

    List<ChannelDTO> topChannels = (List<ChannelDTO>) request.getAttribute("topChannels");
    List<VideoDTO> topVideos = (List<VideoDTO>) request.getAttribute("topVideos");

    Set<String> uniqueChannelNames = (Set<String>) request.getAttribute("uniqueChannelNames");

    Long totalSubscribers = (Long) request.getAttribute("totalSubscribers");
    Long totalViews = (Long) request.getAttribute("totalViews");
    Integer totalVideos = (Integer) request.getAttribute("totalVideos");
    Long avgViews = (Long) request.getAttribute("avgViews");
    %>
<!DOCTYPE html>
<html lang="ko">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>YouTube Analytics Dashboard - JSP</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background: linear-gradient(135deg, #0f172a 0%, #1e1b4b 50%, #1e293b 100%);
            min-height: 100vh;
            color: #e2e8f0;
        }

        .glass-effect {
            background: rgba(30, 41, 59, 0.7);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(148, 163, 184, 0.1);
        }

        .card {
            background: linear-gradient(135deg, rgba(30, 41, 59, 0.9) 0%, rgba(15, 23, 42, 0.9) 100%);
            border: 1px solid rgba(148, 163, 184, 0.2);
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 8px 32px rgba(0, 0, 0, 0.4);
        }

        .stat-card {
            background: linear-gradient(135deg, rgba(51, 65, 85, 0.6) 0%, rgba(30, 41, 59, 0.6) 100%);
            border: 1px solid rgba(148, 163, 184, 0.15);
            border-radius: 12px;
            padding: 20px;
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            transform: translateY(-4px);
            box-shadow: 0 12px 40px rgba(0, 0, 0, 0.5);
            border-color: rgba(148, 163, 184, 0.3);
        }

        .glow-red { box-shadow: 0 0 20px rgba(239, 68, 68, 0.4); }
        .glow-blue { box-shadow: 0 0 20px rgba(59, 130, 246, 0.4); }
        .glow-green { box-shadow: 0 0 20px rgba(34, 197, 94, 0.4); }
        .glow-purple { box-shadow: 0 0 20px rgba(168, 85, 247, 0.4); }

        .tab-button {
            padding: 12px 24px;
            border-radius: 8px;
            background: transparent;
            border: 1px solid rgba(148, 163, 184, 0.2);
            color: #94a3b8;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .tab-button:hover {
            background: rgba(51, 65, 85, 0.5);
            color: #e2e8f0;
        }

        .tab-button.active {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
            border-color: #ef4444;
            box-shadow: 0 4px 20px rgba(239, 68, 68, 0.4);
        }

        .input-field {
            background: rgba(30, 41, 59, 0.8);
            border: 1px solid rgba(148, 163, 184, 0.2);
            border-radius: 8px;
            padding: 10px 16px;
            color: #e2e8f0;
            width: 100%;
            outline: none;
        }

        .input-field:focus {
            border-color: #ef4444;
            box-shadow: 0 0 0 3px rgba(239, 68, 68, 0.1);
        }

        .badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 600;
        }

        .badge-success {
            background: rgba(34, 197, 94, 0.2);
            color: #4ade80;
            border: 1px solid rgba(34, 197, 94, 0.3);
        }

        .badge-warning {
            background: rgba(59, 130, 246, 0.2);
            color: #60a5fa;
            border: 1px solid rgba(59, 130, 246, 0.3);
        }

        .badge-normal {
            background: rgba(148, 163, 184, 0.2);
            color: #cbd5e1;
            border: 1px solid rgba(148, 163, 184, 0.3);
        }

        .channel-item {
            background: rgba(51, 65, 85, 0.4);
            border: 1px solid rgba(148, 163, 184, 0.1);
            border-radius: 12px;
            padding: 16px;
            transition: all 0.3s ease;
        }

        .channel-item:hover {
            background: rgba(51, 65, 85, 0.6);
            border-color: rgba(148, 163, 184, 0.3);
            transform: translateX(4px);
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: rgba(30, 41, 59, 0.8);
            padding: 12px;
            text-align: left;
            font-weight: 600;
            color: #94a3b8;
            font-size: 14px;
            border-bottom: 2px solid rgba(148, 163, 184, 0.2);
        }

        td {
            padding: 16px 12px;
            border-bottom: 1px solid rgba(148, 163, 184, 0.1);
        }

        tr:hover {
            background: rgba(51, 65, 85, 0.3);
        }

        .rank-badge {
            width: 48px;
            height: 48px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 18px;
            color: #1e293b;
        }

        .rank-1 {
            background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%);
            box-shadow: 0 4px 20px rgba(251, 191, 36, 0.5);
        }

        .rank-2 {
            background: linear-gradient(135deg, #cbd5e1 0%, #94a3b8 100%);
            box-shadow: 0 4px 20px rgba(203, 213, 225, 0.3);
        }

        .rank-3 {
            background: linear-gradient(135deg, #fb923c 0%, #f97316 100%);
            box-shadow: 0 4px 20px rgba(251, 146, 60, 0.4);
        }

        .rank-other {
            background: linear-gradient(135deg, #475569 0%, #334155 100%);
            color: #e2e8f0;
        }

        .summary-card {
            padding: 20px;
            border-radius: 12px;
            border: 1px solid rgba(148, 163, 184, 0.2);
        }

        .summary-blue {
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.2) 0%, rgba(37, 99, 235, 0.1) 100%);
            border-color: rgba(59, 130, 246, 0.3);
        }

        .summary-green {
            background: linear-gradient(135deg, rgba(34, 197, 94, 0.2) 0%, rgba(22, 163, 74, 0.1) 100%);
            border-color: rgba(34, 197, 94, 0.3);
        }

        .summary-purple {
            background: linear-gradient(135deg, rgba(168, 85, 247, 0.2) 0%, rgba(147, 51, 234, 0.1) 100%);
            border-color: rgba(168, 85, 247, 0.3);
        }

        /* Icon Styles (Simplified SVG to CSS) */
        .icon {
            display: inline-block;
            width: 20px;
            height: 20px;
            stroke: currentColor;
            stroke-width: 2;
            fill: none;
            vertical-align: middle;
        }
        .icon-lg {
             width: 32px;
             height: 32px;
        }

        /* SVG definitions (Not supported in all environments, but kept for context) */
        /* For a real JSP page, these icons would typically be external SVGs or font icons */
        .youtube-icon { /* Using tailwind for colors */ }
        .users-icon { }
        .eye-icon { }
        .video-icon { }
        .trending-icon { }
        .trophy-icon { }
        .star-icon { }
        .search-icon { }
    </style>
</head>
<body onload="initDashboard()">
    <div id="dashboard-app" style="min-height: 100vh; padding: 32px 16px;">
        <div style="max-width: 1400px; margin: 0 auto;">
            <div style="display: flex; align-items: center; gap: 16px; margin-bottom: 40px;">
                <div style="
                    padding: 12px;
                    background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
                    border-radius: 12px;
                    box-shadow: 0 8px 32px rgba(239, 68, 68, 0.4);
                    color: white;
                ">
                    <svg class="icon icon-lg" viewBox="0 0 24 24"><path d="M22.54 6.42a2.78 2.78 0 0 0-1.94-2C18.88 4 12 4 12 4s-6.88 0-8.6.46a2.78 2.78 0 0 0-1.94 2A29 29 0 0 0 1 11.75a29 29 0 0 0 .46 5.33A2.78 2.78 0 0 0 3.4 19c1.72.46 8.6.46 8.6.46s6.88 0 8.6-.46a2.78 2.78 0 0 0 1.94-2 29 29 0 0 0 .46-5.25 29 29 0 0 0-.46-5.33z"/><polygon points="9.75 15.02 15.5 11.75 9.75 8.48 9.75 15.02"/></svg>
                </div>
                <div>
                    <h1 style="font-size: 32px; font-weight: bold; margin-bottom: 4px; color: #f1f5f9;">
                        YouTube Analytics Dashboard
                    </h1>
                    <p style="font-size: 16px; color: #94a3b8;">채널 및 영상 성과 분석 </p>
                </div>
            </div>

            <div style="margin-bottom: 32px; display: flex; gap: 12px; flex-wrap: wrap;">
                <button
                    id="tab-overview"
                    class="tab-button active"
                    onclick="changeTab('overview')"
                >
                    📊 채널 개요
                </button>
                <button
                    id="tab-videos"
                    class="tab-button"
                    onclick="changeTab('videos')"
                >
                    🎬 영상 분석
                </button>
                <button
                    id="tab-top"
                    class="tab-button"
                    onclick="changeTab('top')"
                >
                    🏆 인기 콘텐츠
                </button>
            </div>

            <div id="content-overview" style="display: flex; flex-direction: column; gap: 24px;">
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(250px, 1fr)); gap: 16px;">
                    <div class="stat-card glow-blue">
                        <div style="display: flex; justify-content: space-between; align-items: start;">
                            <div>
                                <p style="color: #94a3b8; font-size: 14px; margin-bottom: 8px;">총 구독자</p>
                                <p style="font-size: 28px; font-weight: bold; color: #e2e8f0;">
                                    <%= df.format(totalSubscribers) %>
                                </p>
                            </div>
                            <div style="padding: 12px; background: rgba(59, 130, 246, 0.2); border-radius: 10px; color: #60a5fa;">
                                <svg class="icon" viewBox="0 0 24 24"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"/><circle cx="9" cy="7" r="4"/><path d="M23 21v-2a4 4 0 0 0-3-3.87"/><path d="M16 3.13a4 4 0 0 1 0 7.75"/></svg>
                            </div>
                        </div>
                    </div>

                    <div class="stat-card glow-green">
                        <div style="display: flex; justify-content: space-between; align-items: start;">
                            <div>
                                <p style="color: #94a3b8; font-size: 14px; margin-bottom: 8px;">총 조회수</p>
                                <p style="font-size: 28px; font-weight: bold; color: #e2e8f0;">
                                    <%= df.format(totalViews) %>
                                </p>
                            </div>
                            <div style="padding: 12px; background: rgba(34, 197, 94, 0.2); border-radius: 10px; color: #4ade80;">
                                <svg class="icon" viewBox="0 0 24 24"><path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"/><circle cx="12" cy="12" r="3"/></svg>
                            </div>
                        </div>
                    </div>

                    <div class="stat-card glow-purple">
                        <div style="display: flex; justify-content: space-between; align-items: start;">
                            <div>
                                <p style="color: #94a3b8; font-size: 14px; margin-bottom: 8px;">전체 영상</p>
                                <p style="font-size: 28px; font-weight: bold; color: #e2e8f0;">
                                    <%= df.format(totalVideos) %>
                                </p>
                            </div>
                            <div style="padding: 12px; background: rgba(168, 85, 247, 0.2); border-radius: 10px; color: #c084fc;">
                                <svg class="icon" viewBox="0 0 24 24"><polygon points="23 7 16 12 23 17 23 7"/><rect x="1" y="5" width="15" height="14" rx="2" ry="2"/></svg>
                            </div>
                        </div>
                    </div>

                    <div class="stat-card glow-red">
                        <div style="display: flex; justify-content: space-between; align-items: start;">
                            <div>
                                <p style="color: #94a3b8; font-size: 14px; margin-bottom: 8px;">평균 조회수</p>
                                <p style="font-size: 28px; font-weight: bold; color: #e2e8f0;">
                                    <%= df.format(avgViews) %>
                                </p>
                            </div>
                            <div style="padding: 12px; background: rgba(239, 68, 68, 0.2); border-radius: 10px; color: #f87171;">
                                <svg class="icon" viewBox="0 0 24 24"><polyline points="23 6 13.5 15.5 8.5 10.5 1 18"/><polyline points="17 6 23 6 23 12"/></svg>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="card">
                    <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 20px; color: #f1f5f9;">
                        채널별 성과 요약 (구독자 및 총 조회수)
                    </h3>
                    <div style="overflow-x: auto;">
                        <table>
                            <thead>
                                <tr>
                                    <th>채널명</th>
                                    <th style="text-align: right;">구독자 수</th>
                                    <th style="text-align: right;">총 조회수</th>
                                </tr>
                            </thead>
                            <tbody>
                                <%
                                    for (ChannelDTO  ch : channels) {
                                %>
                                <tr>
                                    <td style="font-weight: 600;"><%= ch.getChannelName() %></td>
                                    <td style="text-align: right; color: #60a5fa;"><%= df.format(ch.getChannelSubscribers()) %></td>
                                    <td style="text-align: right; color: #4ade80;"><%= df.format(ch.getTotalViews()) %></td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>

                <div class="card">
                    <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 20px; color: #f1f5f9;">
                        채널 목록 상세
                    </h3>
                    <div style="display: flex; flexDirection: column; gap: 12px;">
                        <% for (ChannelDTO  ch : channels) { %>
                        <div class="channel-item">
                            <div style="display: flex; alignItems: center; justifyContent: space-between; flexWrap: wrap; gap: 16px;">
                                <div style="display: flex; alignItems: center; gap: 16px;">
                                    <div style="
                                        width: 48px;
                                        height: 48px;
                                        background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
                                        border-radius: 50%;
                                        display: flex;
                                        align-items: center;
                                        justify-content: center;
                                        font-size: 20px;
                                        font-weight: bold;
                                        color: white;
                                        box-shadow: 0 4px 12px rgba(239, 68, 68, 0.4)
                                    ">
                                        <%= ch.getChannelName().charAt(0) %>
                                    </div>
                                    <div>
                                        <p style="font-weight: 600; color: #f1f5f9; margin-bottom: 4px;">
                                            <%= ch.getChannelName() %>
                                        </p>
                                        <p style="font-size: 14px; color: #64748b;"><%= ch.getChannelId() %></p>
                                    </div>
                                </div>
                                <div style="display: flex; gap: 32px;">
                                    <div style="text-align: right;">
                                        <p style="font-size: 14px; color: #94a3b8; margin-bottom: 4px;">구독자</p>
                                        <p style="font-size: 18px; font-weight: bold; color: #e2e8f0;">
                                            <%= df.format(ch.getChannelSubscribers()) %>
                                        </p>
                                    </div>
                                    <div style="text-align: right;">
                                        <p style="font-size: 14px; color: #94a3b8; margin-bottom: 4px;">총 조회수</p>
                                        <p style="font-size: 18px; font-weight: bold; color: #e2e8f0;">
                                            <%= df.format(ch.getTotalViews()) %>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <% } %>
                    </div>
                </div>
            </div>

            <div id="content-videos" style="display: none; flex-direction: column; gap: 24px;">
                <div class="card">
                    <div style="display: flex; gap: 16px; flex-wrap: wrap;">
                        <div style="flex: 1; min-width: 250px; position: relative;">
                            <div style="position: absolute; left: 12px; top: 50%; transform: translateY(-50%); color: #64748b;">
                                <svg class="icon" width="16" height="16" viewBox="0 0 24 24"><circle cx="11" cy="11" r="8"/><path d="m21 21-4.35-4.35"/></svg>
                            </div>
                            <input
                                type="text"
                                id="video-search-term"
                                placeholder="영상 이름으로 검색..."
                                class="input-field"
                                style="padding-left: 40px;"
                                oninput="filterVideos()"
                            />
                        </div>

                        <div style="min-width: 150px;">
                            <select
                                id="channel-filter-select"
                                class="input-field"
                                onchange="filterVideos()"
                            >
                                <option value="all">전체 채널</option>
                                <% for (String chName : uniqueChannelNames) { %>
                                <option value="<%= chName %>"><%= chName %></option>
                                <% } %>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="card">
                    <h3 style="font-size: 20px; font-weight: bold; margin-bottom: 20px; color: #f1f5f9;">
                        전체 영상 목록
                    </h3>
                    <div style="overflow-x: auto;">
                        <table id="videos-table">
                            <thead>
                                <tr>
                                    <th style="width: 50%;">영상 제목</th>
                                    <th>채널명</th>
                                    <th style="text-align: right;">조회수</th>
                                    <th style="text-align: center;">조회수 등급</th>
                                </tr>
                            </thead>
                            <tbody id="videos-table-body">
                                <%
                                    for (VideoDTO v : videos) {
                                        String badgeClass = (v.getVideoViews() >= 800000) ? "badge-success" : (v.getVideoViews() >= 500000) ? "badge-warning" : "badge-normal";
                                %>
                                <tr
                                    data-video-name="<%= v.getVideoName() %>"
                                    data-channel-name="<%= v.getChannelName() %>"
                                >
                                    <td style="font-weight: 500;"><%= v.getVideoName() %></td>
                                    <td style="color: #94a3b8;"><%= v.getChannelName() %></td>
                                    <td style="text-align: right; font-weight: 600;"><%= df.format(v.getVideoViews()) %></td>
                                    <td style="text-align: center;">
                                        <span class="badge <%= badgeClass %>">
                                            <%= (v.getVideoViews() >= 800000) ? "인기" : (v.getVideoViews() >= 500000) ? "보통" : "일반" %>
                                        </span>
                                    </td>
                                </tr>
                                <%
                                    }
                                %>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <div id="content-top" style="display: none; flex-direction: column; gap: 24px;">
                <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(300px, 1fr)); gap: 24px;">
                    <div class="card">
                        <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 20px;">
                            <div style="color: #fbbf24;">
                                <svg class="icon" viewBox="0 0 24 24"><path d="M6 9H4.5a2.5 2.5 0 0 1 0-5H6"/><path d="M18 9h1.5a2.5 2.5 0 0 0 0-5H18"/><path d="M4 22h16"/><path d="M10 14.66V17c0 .55-.47.98-.97 1.21C7.85 18.75 7 20.24 7 22"/><path d="M14 14.66V17c0 .55.47.98.97 1.21C16.15 18.75 17 20.24 17 22"/><path d="M18 2H6v7a6 6 0 0 0 12 0V2Z"/></svg>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; color: #f1f5f9;">
                                구독자 순위 TOP 5
                            </h3>
                        </div>
                        <div style="display: flex; flexDirection: column; gap: 12px;">
                            <%
                                for (int i = 0; i < Math.min(topChannels.size(), 5); i++) {
                                    ChannelDTO ch = topChannels.get(i);
                                    String rankClass = (i == 0) ? "rank-1" : (i == 1) ? "rank-2" : (i == 2) ? "rank-3" : "rank-other";
                            %>
                            <div style="display: flex; justify-content: space-between; align-items: center; padding: 8px; border-bottom: 1px solid rgba(148, 163, 184, 0.1);">
                                <div style="display: flex; align-items: center; gap: 12px;">
                                    <div class="rank-badge <%= rankClass %>">
                                        <%= i + 1 %>
                                    </div>
                                    <p style="font-weight: 600; color: #e2e8f0;"><%= ch.getChannelName() %></p>
                                </div>
                                <p style="font-weight: bold; color: #60a5fa;"><%= df.format(ch.getChannelSubscribers()) %>명</p>
                            </div>
                            <%
                                }
                            %>
                        </div>
                    </div>

                    <div class="card">
                        <div style="display: flex; align-items: center; gap: 12px; margin-bottom: 20px;">
                            <div style="color: #ef4444;">
                                <svg class="icon" viewBox="0 0 24 24"><polygon points="12 2 15.09 8.26 22 9.27 17 14.14 18.18 21.02 12 17.77 5.82 21.02 7 14.14 2 9.27 8.91 8.26 12 2"/></svg>
                            </div>
                            <h3 style="font-size: 20px; font-weight: bold; color: #f1f5f9;">
                                영상 조회수 TOP 10
                            </h3>
                        </div>
                        <div style="display: flex; flexDirection: column; gap: 12px;">
                            <%
                                for (int i = 0; i < Math.min(topVideos.size(), 10); i++) {
                                    VideoDTO v = topVideos.get(i);
                            %>
                            <div style="display: flex; justify-content: space-between; align-items: center; padding: 8px; border-bottom: 1px solid rgba(148, 163, 184, 0.1); font-size: 14px;">
                                <div style="display: flex; gap: 8px; overflow: hidden; white-space: nowrap;">
                                    <span style="font-weight: 600; width: 20px; color: #94a3b8;"><%= i + 1 %>.</span>
                                    <p style="color: #e2e8f0; overflow: hidden; text-overflow: ellipsis;" title="<%= v.getVideoName() %>">
                                        <%= v.getVideoName() %>
                                    </p>
                                </div>
                                <p style="font-weight: bold; color: #4ade80; flex-shrink: 0;"><%= df.format(v.getVideoViews()) %></p>
                            </div>
                            <%
                                }
                            %>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        // 현재 활성화된 탭을 저장하는 변수
        let activeTab = 'overview';

        // 탭 변경 함수
        function changeTab(tabName) {
            const prevTabBtn = document.getElementById(`tab-${activeTab}`);
            const nextTabBtn = document.getElementById(`tab-${tabName}`);
            const prevContent = document.getElementById(`content-${activeTab}`);
            const nextContent = document.getElementById(`content-${tabName}`);

            // ⭐ null 방어
            if (!prevTabBtn || !nextTabBtn || !prevContent || !nextContent) {
                console.warn('탭 요소가 존재하지 않습니다:', activeTab, tabName);
                return;
            }

            prevTabBtn.classList.remove('active');
            nextTabBtn.classList.add('active');

            prevContent.style.display = 'none';
            nextContent.style.display = 'flex';

            activeTab = tabName;
        }

        // '영상 분석' 탭의 필터링 기능
        function filterVideos() {
            const searchTerm = document.getElementById('video-search-term').value.toLowerCase();
            const channelFilter = document.getElementById('channel-filter-select').value;
            const tableBody = document.getElementById('videos-table-body');
            const rows = tableBody.getElementsByTagName('tr');

            for (let i = 0; i < rows.length; i++) {
                const row = rows[i];
                const videoName = row.getAttribute('data-video-name').toLowerCase();
                const channelName = row.getAttribute('data-channel-name');

                const matchesSearch = videoName.includes(searchTerm);
                const matchesChannel = (channelFilter === 'all' || channelName === channelFilter);

                if (matchesSearch && matchesChannel) {
                    row.style.display = ''; // 표시
                } else {
                    row.style.display = 'none'; // 숨김
                }
            }
        }

        // 대시보드 초기화 (화면 로드 시 호출)
        function initDashboard() {
            // 초기 탭 설정 (기본은 overview)
            changeTab('overview');
        }
    </script>
</body>
</html>