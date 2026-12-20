Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806277;
	b=rflhwZqeHG1hEYLW50+wt/nURszC5TLJVD/RwwRh8/Sq3IxVik6CK0UwMcYXI86XFRE3
	 2TTUBT23es+WO+NGPXOhUcMunkCuTSK5Y27PBi4ldxo6XgcFHL0934HryDSSnh3Ume1dF
	 BRJiSmwZQuMV5XRi/oZ4e8VjRhk7xclp5UOllwhnCfJalm2lHrynYslYReXMrLYdUUzOb
	 7N1fY8CEdvTGeZOXTDW9MasgNfx0sMCExGeoTXCf4lXAn2Zuswr7snlDY57whvhBp+tXO
	 HUgI0Iw5zR4RQUhx7XUy8V9w3DkEl7UwgBQHYVxGMX7veaVr9j8JXawnXdZE82aO+VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=e1vjHpm7CCuS1i2VmLLCZAYenjg9G/fQL200CuWN15o=;
	b=fIE5lzyy1b4ZrGcj+54xMx/K7zPCh8UEgNNlaExMF3g3Lb3eT9BQb7zWcf5uTdeqPro+
	 k+2DdksGXS99Uxy/Q7JncGl8SjqJLIui/iJlFXG8LUOenjemAzzNpJcboaxOBf9zZa8uH
	 OoGZxrjXMehpuSFo/6B4JYD2S7QGXvG+0y/IJWJuPxgj1ODnK+uQj4dIpIIYqOYvNVMDM
	 gAfRea84/LI7qeQKK6OUz4e9cbqcpyZjzXmWyYu4nU5OXHxaAtLONFRekpIbp/z8f7dpf
	 g4EhrieKIhTmJeDJWnaU3QCtbL/7+WV/SmGuaHy5v2IxZnyDFx59zCgwCergD9efZ1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=rQVjdJ80;
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4995606A333;
	Sun, 20 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4995606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=rQVjdJ80
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=e1vjHpm7CCuS1i2VmLLCZAYenjg9G/fQL200CuWN15o=; b=rQVjdJ80W7tTyTGpIlvrW5mCGl
	lPtgA65EZ18apYz7HkDu3aT/ZcyVFdTS1xd0n2MT5yOUPiLViUhzz4Be9UCx9SXYAfZNk53uvnrgF
	p8jwhKJF8/EooZJh70yRqjwjiPRNJk3hDlfjc0eYZkLxEjsA45+4J+IcKA0sh261UmuA=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXD-000000008ed-2p17;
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
Subject: [PATCH RESEND 2/7] dt-bindings: display: panel: jadard,jd9365da-h3: Add Higole F8R panel
Date: Sun, 20 Dec 2026 22:37:15 +0000
Message-Id: <20261220223720.483103-3-dieselnutjob@tuxtab.com>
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

Add the 8" 800x1280 MIPI-DSI panel of the Higole F8R tablet. It is
built around a Jadard JD9365 (it reads back ID 0x93 0x65 0x04). The
module maker and part number are unknown: the F8R is a sealed,
waterproof rugged tablet, and opening it to read the panel markings
might compromise its sealing.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 .../devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml   | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml b/Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
index 9e20e2faf..4bcf4d104 100644
--- a/Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
+++ b/Documentation/devicetree/bindings/display/panel/jadard,jd9365da-h3.yaml
@@ -20,6 +20,8 @@ properties:
           - anbernic,rg-ds-display-top
           - chongzhou,cz101b4001
           - dcltek,dt300250
+          # 8" 800x1280 panel of the Higole F8R tablet (module part number unknown)
+          - higole,f8r-panel
           - kingdisplay,kd101ne3-40ti
           - melfas,lmfbx101117480
           - radxa,display-10hd-ad001
-- 
2.25.1

