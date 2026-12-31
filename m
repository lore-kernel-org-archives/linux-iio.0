Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686948;
	b=mYDxZLy9/+tmchCHr+uEOdP1DSccKk4KNDT6IkdNQJaca/GRPJDLXpRdJNXOTNen2vTg
	 PoDWQkjujN/HK5VwN1ESMs3dM8gAPlriwOall/2cypmDcWVqYYeaJCeHxK/6Rbq0bVCQC
	 J69D9ZPEOQXaybK2U71lC+BpezeXIq2/on5d6pCwWYMogATX6u9NYPOx69pPFGSy8H7ac
	 A1Br/iVwlJZmu7NYOohvXv6y14Ug1g14ViRVFYTEqLNp6Oj38EBO7BMDjiIp+9PNKoFhA
	 TIbVshRBgAuGYFf1DO0AHeGKmB1n7aKkLRl/A1yEyXUgUYeAGkZ4FGndXLwPKwGs9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686948;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
	b=PFro+G8+7bTiysw9grurK7k1lmHtuWUeYrbIJAUVVartMZHxe2BWdhRJ9wFnebnzAlxG
	 3wOxJ9MeYnFwzX7lBBS8sguTb++bmph0qqyjT2ovP6BgVQxM3X1K6WrYPugYJkrK8J82D
	 j+YaXILBtM6O4q2yUBV6oEWeKCJGLhvY7DYsJlgDmEWbNGfZnEwNnMvhcnAHZagAgCAsL
	 +FYa4qddVaTl6Byvmv438FhUgABB7RbKHLmlta9EpGQYF21XrqUqByyk7rZt5nV0RfqP0
	 D6nJEYWMDScpcKgHPAusqqAmJK+g3xOUFKqB5Hd6DhJ45bcon6e4JQtYIxV4Ho3TcQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BKKp/D3Y";
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B21E6606A68E
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:15:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B21E6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKKp/D3Y
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2ca837d99so2392314b3a.3
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:15:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686947; x=1799291747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
        b=BKKp/D3Y9dCDLwtC0A8T3SEvBEQacS504kBTcBh8d/R7qtf1Ky3KT2lIQbktmtyMBa
         1qlHQVCNN2lIQCPTKjmwQSdsK8cZ2p0oP3oHIOff+eXzAQ7VFkJfH1W2as2SXrAQg4Ze
         sHJwfY4qKvJwWUtNe1IoLxtZp5XGYa/XYdp2vwbcdkwY2FAgaPTrL7qjQSJtqGPXpCyN
         XEjJ0Uz7n8yH17Vnp2Pm76j216yibQQy+wLQfuXJCSxA7Agm8r48RZYBgFNdb0H/kQpx
         eOyhC1R7cPSy6ii4qDeZgXUMq0RE2fwjl/qdObQvzye20h/YGpS0wkeqUw7yeuvPOHtB
         2dXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686947; x=1799291747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgkMdRwjfbGZPLPvYLB/UsKeMuQLvhA3mO8pA5hxO+w=;
        b=yqhYdnZc3Fs224fZ6VJHDp3QFK3LFEQJs6U01O66Lep6uiWdJgBdF+D+ot+KL3gcJn
         F/eWjQuya2PssCjhGkk9g4lihLH4PVq8VDxkaCYyCXw2cDsqZoTjCYKUsrjjvzSmso5U
         H4NZM4nA/cjyW/l5/3BW37PhNc/s1kw1WtMW280la9qeczeO3Cxo94FszVu8IQV4n/o5
         4pVqrl55wSxnEirMY8feMJXFuHYvTz1a+jmKw5oY0hSB6VBlQPoi4G36hLSDIlltI0m+
         vKEAjQUfdytTLbOQOIJu3V84DvyFufWVYQV93u/ZsF3BIqx8UJ8eDce6llUh4mQm7oVs
         UXsg==
X-Forwarded-Encrypted: i=1; AL+hErHPS33VuAk4txAGmT450Jv4+XPJTgCCuUipzi2rEfa9qElyGKS3WM3tJkkTvD+Z7cHUQqRm/Agop5w=@vger.kernel.org
X-Gm-Message-State: AB4q+uEBkXI2ImXxGqqd0LQsYkoZgHIp3UXgzQLBu7WkWOJYZAusb8+5
	l5+mOECjMhSJcY+WxeX2Iau6Bfv5CvrX+EY97PnhWg7sBPezaWwI3EqJ
X-Gm-Gg: AZFdTZdnNyL5HoczYnqOfFfGhtBeG61hQFdiLt+aFVD0W6SilFJyJpN/DiM/I6JqPyz
	I1LV9x++dVQtnzbrLWwNjn22l+M/X4/OGwf1dL8Hg44B/t6x5QlUNGhbGVPejf1ymnZKlmDqBr3
	Ggv6KxzeHXSqjOQk3Mc7i6U5ie/5G4FUr1/jPLasu0cNsclxzYS8upX+kRkc6PFCPMmP8C4UyZK
	/dhjjT6lA95Xc4txHT/QuxW2xz5oZkM+P2LTzzJVl5sr89WC9BW8+hTFXdNVXKAUtdFDas+ye5N
	JacOTpVd3+kkP/AisVLZBOhKiTOYzT9iHOJBxTEpHG3YUN3WV1Hv8wLdWwYdE0BEaoPpLXZHI4y
	nOODQdcj104rERYoalpZF/f8/9TDp6PaST/ROhMnMln+8ZRhWPZDLARw/R0KrnXjRPnCenWd4OZ
	oc+JNn7nIF7iRaGsXkKovHdGgY9zanxTciPrqTylFVxM3wlXlgMLv9BhxwjXiecvZIbIJ1slh5h
	6E5hX3Hnp/7dQt9CyAXC8hgOpNJiEfX77Wbz81zig3TgS4CPKPkIme54aGmVOor8yyklWtZ4dz4
	PE1ts/CWASSCXzN9jZb67ey5A845CxcIY4m0QEaJW0v+8SHUNqQ5HyIDhAMmVU9jhbJmcXeoJSc
	L/IAl6a06QMpg1GruxoPAacqeAReDDWvue4wich9OautBLo8MRxIXf6oaxtG/KSXmLPo5BvbtuN
	g=
X-Received: by 2002:a05:6a00:4396:b0:8e1:1016:4835 with SMTP id d2e1a72fcca58-8f274d923cdmr22980116b3a.37.1798686947088;
        Wed, 30 Dec 2026 19:15:47 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:46 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 3/3] ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT
Date: Thu, 31 Dec 2026 12:14:56 +0900
Message-ID: <20261231031457.56-4-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

The GP2AP002 light sensor needs a current reading from the 24 ohm
shunt. The current ADC selector supplies only raw temperature
codes, so the shunt fails channel configuration with -EINVAL.

Select the calibrated voltage view of TWL6032 input 4 instead.
The physical connection and resistor value stay the same.

Fixes: f768d54723d1 ("ARM: dts: ti: omap: espresso-common: Add common device tree for Samsung Galaxy Tab 2 series")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
index 07c76a80c..d39cde85c 100644
--- a/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
+++ b/arch/arm/boot/dts/ti/omap/omap4-samsung-espresso-common.dtsi
@@ -205,7 +205,7 @@
 
 	gp2a_shunt: current-sense-shunt {
 		compatible = "current-sense-shunt";
-		io-channels = <&gpadc 4>;
+		io-channels = <&gpadc 15>;
 		shunt-resistor-micro-ohms = <24000000>; /* 24 ohms */
 		#io-channel-cells = <0>;
 	};
