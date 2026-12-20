Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806278;
	b=gBZ38RU/GioG5WJA00PNJFWLrHpD2CNhmVsjCjPdBxuoI6QAhXOIGhGf2oxOXhBElizH
	 FKOLF9th9dCI1WQaoOhEnxARbZaMDCuja5eLnVrKkMHGlzBPJQLdCxPBs5MZfyHIw8OF7
	 8XLEmIjqnVWM/OBRFLXPxIp2pmjAlx9E9dfNj7xCZiWW/IL/iJ2y1zJL8kDRBsR+EWJ8t
	 x1S1T6doHfLzcXbzw9i2+RKB2/S7SqToijJsSiZHa80h52TadcwZZJPedRZwVHrFb0N4Y
	 sdQ5tg1bUvIPsxFYOH0wZFMcJKWvtgg/Dy8lPbo3XV1DSZW/A1r4FJsu6l1kHNRtb6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806278;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p3BbvAWh/mTP0q1PiiRkT2q24M4TP0iEqxmScLCgzVY=;
	b=v/WoP6XZmYVSOHOuY5Oc/Q0ZQxxRfhDxNg0gxe4uFcMh12rc6jboPCS7EH1Ge5nV/x1z
	 qbnjk7BW0RdRfVSS6thRezUtoPsAwD5LqFfnfBsQI5/IU8IG1Qb8Ce7z1QUMwm59WWUNF
	 stu+VPhgdJx0g1tZ39qfz/qIlkF3JQ+oS05Sq9GFdfBIOpTxWI1XEBKj3+0N8iZGDKkKy
	 TPWDE5iDUPJZR60OdYfSj1jwkxBXKdWc4IRSvfuesiA2a+ldi9okLkJxFDeoj237jQ/pY
	 XSbPThvjr4auoV06ub+DYwUuUfLv6OLaomFEKKW7yFGM9JVjX1Dx2J8RhxSHaYOOC4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=bRiazE7q;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 688AA606A69D;
	Sun, 20 Dec 2026 22:37:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 688AA606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=bRiazE7q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=p3BbvAWh/mTP0q1PiiRkT2q24M4TP0iEqxmScLCgzVY=; b=bRiazE7qUmG1wMJVusv3P8iUZ5
	60d9meKgZJrXBAkBh+TLGMQP51i4djHMMXk0LklphdNlx6JGegCDJIYdwj5PWK61bi0dGhH/uz/U+
	rhN0lYf6JkbY0CXI6+ZVwPIulrJ4O+tMIu3OMw7PQxxObcxf/V2FGu1MsMEQeLPuOgFk=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXD-000000008ed-3hw9;
	Sun, 20 Dec 2026 22:37:43 +0000
From: Philip <dieselnutjob@tuxtab.com>
To: Andy Shevchenko <andy@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	David Airlie <airlied@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Jagan Teki <jagan@edgeble.ai>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Rob Herring <robh@kernel.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>
Cc: devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-rockchip@lists.infradead.org
Subject: [PATCH RESEND 4/7] drm/panel: jadard-jd9365da-h3: Add Higole F8R panel
Date: Sun, 20 Dec 2026 22:37:17 +0000
Message-Id: <20261220223720.483103-5-dieselnutjob@tuxtab.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
References: <20261220223720.483103-1-dieselnutjob@tuxtab.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the 8" 800x1280 panel of the Higole F8R tablet. Its JD9365 is
configured by OTP, so the init sequence only wakes it up, as the vendor
BSP does. The panel ignores those commands until the host has started
sending video, so use init_in_enable. The mode needs negative sync
polarities.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../gpu/drm/panel/panel-jadard-jd9365da-h3.c  | 48 +++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
index 825d1f590..a81f87f93 100644
--- a/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
+++ b/drivers/gpu/drm/panel/panel-jadard-jd9365da-h3.c
@@ -3188,6 +3188,50 @@ static const struct jadard_panel_desc dcltek_dt300250_desc = {
 	.init = dcltek_dt300250_init_cmds,
 };
 
+static int higole_f8r_panel_init(struct jadard *jadard)
+{
+	struct mipi_dsi_multi_context dsi_ctx = { .dsi = jadard->dsi };
+
+	/*
+	 * The panel is configured by OTP; the vendor BSP only woke it up,
+	 * sending both commands as DCS short writes with a (zero) parameter.
+	 */
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_EXIT_SLEEP_MODE, 0x00);
+	mipi_dsi_msleep(&dsi_ctx, 120);
+	mipi_dsi_dcs_write_seq_multi(&dsi_ctx, MIPI_DCS_SET_DISPLAY_ON, 0x00);
+	mipi_dsi_msleep(&dsi_ctx, 20);
+
+	return dsi_ctx.accum_err;
+}
+
+static const struct jadard_panel_desc higole_f8r_panel_desc = {
+	.mode_4ln = &(const struct drm_display_mode) {
+		.clock		= 78000,
+		.hdisplay	= 800,
+		.hsync_start	= 800 + 80,
+		.hsync_end	= 800 + 80 + 20,
+		.htotal		= 800 + 80 + 20 + 80,
+		.vdisplay	= 1280,
+		.vsync_start	= 1280 + 16,
+		.vsync_end	= 1280 + 16 + 8,
+		.vtotal		= 1280 + 16 + 8 + 22,
+		.width_mm	= 108,
+		.height_mm	= 172,
+		/* The vendor BSP uses active-low syncs. */
+		.flags		= DRM_MODE_FLAG_NHSYNC | DRM_MODE_FLAG_NVSYNC,
+		.type		= DRM_MODE_TYPE_DRIVER | DRM_MODE_TYPE_PREFERRED,
+	},
+	.lanes = 4,
+	.format = MIPI_DSI_FMT_RGB888,
+	.init = higole_f8r_panel_init,
+	.init_in_enable = true,
+	.vcioo_to_lp11_delay_ms = 20,
+	.display_off_to_enter_sleep_delay_ms = 20,
+	.enter_sleep_to_reset_down_delay_ms = 120,
+	.mode_flags = MIPI_DSI_MODE_VIDEO | MIPI_DSI_MODE_VIDEO_BURST |
+		      MIPI_DSI_MODE_LPM | MIPI_DSI_MODE_NO_EOT_PACKET,
+};
+
 static int jadard_dsi_probe(struct mipi_dsi_device *dsi)
 {
 	struct device *dev = &dsi->dev;
@@ -3298,6 +3342,10 @@ static const struct of_device_id jadard_of_match[] = {
 		.compatible = "dcltek,dt300250",
 		.data = &dcltek_dt300250_desc
 	},
+	{
+		.compatible = "higole,f8r-panel",
+		.data = &higole_f8r_panel_desc
+	},
 	{
 		.compatible = "kingdisplay,kd101ne3-40ti",
 		.data = &kingdisplay_kd101ne3_40ti_desc
-- 
2.25.1

