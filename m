Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686918;
	b=CmbAt4QKTe46c2PSW+0ezgKOWSua34mURB9sbQvY+4s8KEpLEonH2M+VrigVMY5j9NJg
	 OlmHNU8Zbpm/vWwyBEEQNqFqe7V3L3dcF9lNIWcicAiTy+TEaUlr1+4gj2JlNV7VLyopd
	 wPKMn+UrzPy6lwHg5UuH1uOUwrwH35Ijdp6auaYgaX2Uc40FomfFAOQx/B3S660aGJcWG
	 zlrnRv73eKY75P1VE+MmVXMd5x5fXH6m/gOcrXZyH79wkDHoK8F5pRcFcX7yyg4WPYehC
	 v0IzvLT04GJcc6CPamaMzcQ98kRJDu5qieSwu1Plu9EQNZQoZVMQoTm5bGER2jyVSig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686918;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
	b=Ldi4p56Qblr2sN03Xe2HZs8WFUx5tjsNEjq8f93jDLPzqFt7P8yjgPuHr58XNfj5EtzF
	 1BmM+2rh1BXBP9N75YCKmE73rgDZesXFpoPHOfenOc8ktPeo6tzLLAlKoXakYuDwns3dd
	 S2t2yLRrQTAff+CTT0CTsWeh8eWaAekWeq7qxXBOgVCnDpKaC+kB04ZK/DlN/4nutHsj1
	 FlTTKe84TDpm5YkGd1qhg+H0xPXYpQ7LR+MgJm7IcKc67qi/ZfCUanCyl0tlKEotDtHcw
	 mmiK1G/50t8azo3CGF9HyZXKVfZEl9SVnPzebS0eTPztm8azzsCV9I2F/J4NE6EJFTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fLETU/d/";
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8693C606A684
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8693C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fLETU/d/
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b2382bf051so4021856b3a.3
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:15:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686917; x=1799291717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
        b=fLETU/d/GNtyxBJ42hZItZGiBZmwPFIFIEy/K0psWT+AGxD8KFK9ZECnOxlgiI38K3
         jm2es4mWed+uAYL6eOXS6o4MwMAkKX/VrTjF0hDr2+wjij4xKhrddZVAArAzDH5cg+cj
         l9J0yVjdSuWXKMFwlAZxXAHgZ91Z++VR8weXFceosIn86KW6UNymxeUSjeWwXelfrpDr
         zPsFOyGaG+G/T82u1aAwzG7A7Hjgueps9w1Lol6m5pBjojTNftby25nHEjreqOsysc1P
         oGlZ31rVCxjMraDNXhAoVMdfn+ViQowc4rHkMZTp7YYn7cwRI061QiCQddYqKuuEVU1H
         dQNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686917; x=1799291717;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xA3myBOawiGMNyiMZ6yWgp6OEjq525nZGR6ipgEmloA=;
        b=MruQ3u8s2jSK0+eGulzUIjxR6jwDUTrmv0766N6/7+v1tbExCnJ6QQ5YG+SwMqv1ub
         ehToI0pQqR+2fNLhZpcy/0DZeVUyh8eDcFMfe0f4AgLAS6dLEh1Syo9wjTUE0915tQbA
         lpEq2YkiEwwcBCQkmVZmzGf3W3vdcP/ynwwjOfefa8sB25MRwWQnXI+CAnElhnn9W7nj
         0fvLSAuUfu9R7B3+s0mr3SaQ6OB+v1PmIHPf78Gb0YHGaibLvmMHQAYiN2pOWdoYu0s2
         jbnAGjjP7MODiOp1BSerSbn9FAERvlWCq6Eo53WDRBsVHutiuiyT3fLY8zU2+91dE9YG
         /iJw==
X-Forwarded-Encrypted: i=1; AL+hErGYnQOzIqSUlUvJtS4Fr4kJ379m0Z2EACjsdDz+RnAbWnnUqE88tdWBcjh7HTOsojFI+pZtdjW62Es=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuNLWKP0XTLTCxgCV62vfvOgSXzn3Xs5o+vh92Avr961SzEWLC
	ikW//KcJRlEUvhDQXY/yoCbLogGj7uvN0rIO1T3Jt/kPclqHCk0AaIc4
X-Gm-Gg: AZFdTZcJ8Z26epc80Mxi7NS17KbmtOo1gCyCND/oOFi/pdRvKsA9hUhYP6oxN+U4xlO
	MOlLlflxrMIxonDAg+ym3UIyMs9KUj3Wd56zWu6d65hi6uSMP/AdXkil1B8HGfX1dqWkTmWkAZ6
	xZqP3FyA0Uj+6dV0YItxZn6+sAWDPrmSrLkp+x13ATiBWH5hDJaR9SN0kN5zIxlQ5FPRkYy6a/Y
	BlCH74zg3VRcCJcwhgCAHczKIb6I9Q9sAFbqozbOYeJrWtn401jhUdzcvn0f/rKrdSRsghGCW1J
	DEtVD3mgRU/n6+wC2qQNcHdIhrVvs9/gNrjECGaL2n5Bwrmd0GtUpptHSImwphlGc0/wRbaf+Ks
	V7+pIC0HOiZbwVuiHtsb3YDZc+588CzPCHnqrqSyqI87XHsT6hAr7/yyUF2yRgWniwrLGYNfiOE
	unbsDd90PgH8kUvSlbDzo5gyoqiu/+Qbj+UutoxnqdiRY97Wpj7uVwHId6riYsgnnv0w5oFG7LX
	8NJNsjjm1REYBC4nnwsiAIcUi/wDDipjeYL5mCnh0BzBV91c4QPdeXdZobptSSeWLUcL+vVvPu4
	V8R4PnotHyCzqEm2VUeegcGpOlddbhhBlQO1Y15I0iJXnGWuDHJV8afEIZeOEwgt+STM+OJOTa1
	7gObZ+pP53jA5JrTXQ3CgZOM0Y9yhqO5BO0Bul5V2eyZWkY8Rja+xNN2eQUxRXHQAnPuePPafL7
	8=
X-Received: by 2002:a05:6a00:3693:b0:8f2:4149:ce5e with SMTP id d2e1a72fcca58-8f274d74b6bmr21880208b3a.32.1798686917003;
        Wed, 30 Dec 2026 19:15:17 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:16 -0800 (PST)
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
Subject: [RFC PATCH 1/3] dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
Date: Thu, 31 Dec 2026 12:14:54 +0900
Message-ID: <20261231031457.56-2-carsonwhite060@gmail.com>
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

TWL6032 input 4 can also measure a general-purpose analog voltage.
Describe an additional logical selector for its calibrated voltage
so consumers can request millivolts without changing the meaning of
the existing raw temperature selector.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 .../devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml        | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
index e779a8986..4f9aa8293 100644
--- a/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/ti,twl6030-gpadc.yaml
@@ -25,6 +25,11 @@ properties:
 
   "#io-channel-cells":
     const: 1
+    description: |
+      The cell selects a logical ADC channel. On the TWL6032, selector 4
+      provides the raw temperature reading for input 4 and selector 15
+      provides the calibrated voltage for the same input when used as a
+      general-purpose analog input.
 
 required:
   - compatible
