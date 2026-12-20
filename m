Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.195.150.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797806277;
	b=gZ2n1+79ojidLu/SkNTLmDqgCcFk3WfBva3e5pQqZbJgd50ftj79iAHRov/23J/DLxIm
	 WAdIobjUQNvfE+rWiWNGLqQKACG4ScG0NqrB7oTorqmD1IDrin+tblk2Ytiw0lOpsPxX3
	 3hy+wsIi2phdUDo3EbPUQmhlUe0cxSP8u1i8gVhm94GN3pc5cuinuMQjYVAFeyzDDXMyd
	 uSBJYkTLtT66g5buy4xwTOuHoZLOH/wA6dknITgWw3OZ5SvN6DS2IJ41WEj6bSdkksv5K
	 h/ikyapcFnhSx4Rlng4WebdDfs7JrMkJE/cH3THYQ0azoEutKiQuopT10sl/BP0Ztbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797806277;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N1z5X8POf25/aRKbh+XXuzhHCrujgR0/ATM9HN0o3gc=;
	b=zHs8UxmzCyT58VNlczrvw5tGnoodOtahMQdf2ss4EJLpOp0alD7PBJc3X/ODYxpx0WAF
	 Nwta4J0SlwRABAu8Ap5suLP9fC7nv+1L6wof0eX7dis7p9kfUD0YL0VNRiHfWr9bLZCpZ
	 3ZM48QSvKtIza2jffTHn9VY+gDCmcwSMB1BRfvUi+64JTENrPh579pC5hGao3hRUoJe0k
	 WZ/25WBE4wIkuVyGG3+gjgP7NN1R6yl6dBZwfTlz1QrAToZP74igJZ+x4Ag5NXctz1OHf
	 SMNtxls9IRKo5zl1w9W4wlQhu6qRV/KDJp5EZ0/eLtlHnRXdLjSIbft74Mpytm+sVQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tuxtab.com;
	spf=pass smtp.mailfrom=tuxtab.com;
	dkim=pass header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b="aFW/sv8v";
	arc=none smtp.remote-ip=51.195.150.36
Received: from mx.pscan.uk (mx.pscan.uk [51.195.150.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54E1606A334;
	Sun, 20 Dec 2026 22:37:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54E1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tuxtab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=tuxtab.com header.i=@tuxtab.com header.a=rsa-sha256 header.s=2016050301 header.b=aFW/sv8v
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=tuxtab.com;
	s=2016050301; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To
	:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Unsubscribe-Post:
	List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=N1z5X8POf25/aRKbh+XXuzhHCrujgR0/ATM9HN0o3gc=; b=aFW/sv8vSRTfC4Hi9sHDxvfLQS
	4RpHccat88nnHeuiJIW6X1JewLdAy6Gzl9Lz6hURdDMB3A6rJCAVH0fVGaM29wY5GQMw9JhRhhdYf
	v13i8loXebYx7nyqVzA/oZZ0whMBHMpF1PWgwAERdmXIarDDSHEiTf6vA4i6GZ3N7WZ8=;
Received: from [2a00:23c8:5aa4:901::1f6] (helo=desktop.lan)
	by mx.pscan.uk with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.3 (FreeBSD))
	(envelope-from <dieselnutjob@tuxtab.com>)
	id 1xfPXE-000000008ed-0gtj;
	Sun, 20 Dec 2026 22:37:44 +0000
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
Subject: [PATCH RESEND 6/7] dt-bindings: arm: rockchip: Add Higole F8R
Date: Sun, 20 Dec 2026 22:37:19 +0000
Message-Id: <20261220223720.483103-7-dieselnutjob@tuxtab.com>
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

Add the Higole F8R, an 8" RK3566 tablet.

Written with the help of an AI assistant (Claude); reviewed and tested
on the hardware by the submitter.

Signed-off-by: Philip <dieselnutjob@tuxtab.com>
---
 Documentation/devicetree/bindings/arm/rockchip.yaml | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/rockchip.yaml b/Documentation/devicetree/bindings/arm/rockchip.yaml
index a24949b16..9d1719e5d 100644
--- a/Documentation/devicetree/bindings/arm/rockchip.yaml
+++ b/Documentation/devicetree/bindings/arm/rockchip.yaml
@@ -770,6 +770,11 @@ properties:
           - const: hardkernel,odroid-m2
           - const: rockchip,rk3588s
 
+      - description: Higole F8R
+        items:
+          - const: higole,f8r
+          - const: rockchip,rk3566
+
       - description: HINLINK H28K
         items:
           - const: hinlink,h28k
-- 
2.25.1

