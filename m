Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773596;
	b=Egcvc4P4RlRVJxPaHc5x7mdyxcqvEy/g6an51MmKGXQfSpCDUTMqQWxRmc3GzqibYhwq
	 39PfCba241yi2Y+z3KwWXSjAkHo68OE5UaJHiefB2ps2JsxyWr11dvpOLlrhrDhSu6KIs
	 WcIimWR3zT6vCO546eOvRMyQvBzBHZIj7J1d7vre8SpQdPM/di1uu9/48dOefgAFXmbI2
	 NXJe9DkSwAOq6b+vt4KAQGeX8uZWT7pwE2MglVL8xfo/50HFJz5x3zBmmmMZnPxODSuPy
	 u/O8ks5ezrn3McByZPSOPUlKnRRWJRfB1dBxMa6bFCItNj93t1Y3GWDPX5o9bqASOwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
	b=svENSGDdhLeQ0zNZAIfgJJVpp5JZ1q17aPau+I3RconfuVfCA1SEm4b6RYhTV3ME/qno
	 boEgvUVoIP5ge4ms3YQwo946vGfQSPS/gIyoLrqCk3jemzo4NtqywSdsd/y6xCGvUdb/I
	 ERYiQuNuB4WYSMp7ac3UyT5QYk+Baxy3LcgIHFWh53KQVDD0GzutCbWFB94NOk/+VrHJD
	 uNt6qOKSwztVMEbceCl4Q14G7NgdQsot5/CTH06AmTIXJmn9f2PwMb0h4HbyMAAKtaWCy
	 tVHrjZQ4aaIvTtfi4cCB8OLXqYrIxUZazWS3pBJopZl2OdKWgWQzk9e5OryqVtL6dSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqQHWPP6;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 850DE606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 03:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 850DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TqQHWPP6
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so2604831a12.1
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 19:19:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773596; x=1799378396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=TqQHWPP6ZYbN+nqlPvWZnvHxGfFaoGkbkCtzoyI5RONJSaIxdFisAbjF4H4tvNe+zz
         CfQWQCE6m/11SYMcLMnkdtNILxXNG1mLL7RkK7i+qdWlcISN1NoKGvQbnVfVBlBRizwV
         Q5Jsvmm1UkLJqHqLFjH2GewoLvVH6TG7KvGTWmoQp5DcbcyBakDWMh5eLGp+BKOauSsO
         sKMrlHkRxF7T18SFUvZ0+BaQ85wOgkoZuQw4YEZmJpmrQTgB02X7C//o5iNh1a/9gFdv
         /b7oRfqgb5rxND6X2AFPi6+THvuUNN0h0FNPBtawLcPKeWZg8RTd+ABLUZh5x7h6crr5
         YNNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773596; x=1799378396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=I28nHKi0+hIu9HFnoRmilC5PreIEHG8sHsPHHF1M+NjznI2tlbd9vQSbW91oiQIyb1
         iFxxKU/A95Q8lTMjyoW2M+7gySHDSIiPT1c1BQd+OeH5FGW1w4yiDmgDVLC+TFnKlHqq
         rs45WlPe8Jds+jTsMhay0Nxb1w0V++9bfb1J5ClzEckVTjzcoTI6DYDzeNp/b++BbBbD
         YhATfhCJks5sdjL3vX9Z1gDY0ydfAmnNit7LAumjrcKD2ElFRT80xMy3HBNfSCHhmqgu
         lC+u8yN16IniGOHwd57eTsI2pxGxDJWenn0YEygxb4Ny+xhOSGAWc551/YFM2vlHkenH
         rFOA==
X-Forwarded-Encrypted: i=1; AL+hErFrbMsbVpqY2pmJeKgprlc4ZKNzDEX0vkjet/XfdSOQvR2X1OfN6csbGjNmzjcPcM/fzkCm99xUH6I=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHvreZ1FtcdlF41jsbPtS6aTf0ufjF8oKNSk/GF484bfJvfkF5
	s+nWZjyhcj/QVVsevb23lTkO+a50pqOh38h0zmUwicRHgLo8WRjVHGbH
X-Gm-Gg: AZFdTZdJt91+cQUeVec/20LBP6zwFn4VvANZ26r8qXXPuDE4r8aD0kUlHKGBjk8uewi
	L7PLjk1Bww5lZyVSpZGK5BrHzMgAgZCJ7Uzw48DoPsYgEa24R7a8shD9WrH9jt02Q1GQOL5XrN/
	YrY/lVzBz6Prn38kpGf4fEjEBVzZU1K6zWhSrvZSIG030qiCSjad0VfHK2Z79FGgZ7MJ8iLOuhw
	fSZ5FdO+EMCItOSvET71s58Nd/wu/o31twdYt1rTQWaq1UlzuHx7vHIQeTBaB7ubX078sOHPUEF
	4fZqP74ViDiCiil/5XN++KmflabGm0CrH4b/taf4OrU7ih/IfEA07/CG9bzr6hBh9Yj/Fjasoe6
	46EYpaTrjqJlePxXPIIAlxKRYK7UDlm3ZSD/ZWfEBByBhrR6QE8xyRybaTS7KHGVjRWhZK9h98T
	9/mtIVd/oR9/CBgRwjXbtv8Hz7O+/DTas4HWY4Xeu0ZYxvbkBt2ZbzX/a6GvRv/vWcjJG2LgQWO
	xjYtBlEPJ23AISmTlxCMGdWSipf+y51DQDATGuqRP2rrBpOCbvXGwJX1NKOtx1FMQGuxobxv8Jc
	XPFlD1JnghaJD9b639vxFjm/efKXKxy88iCAe6yJE3992evDflHKRKTlKN9nSm7y8ZWBaJlZiav
	5bEzC8dW9ltRCRKBWFqbSvl+A/04NOuMpFMDkAf3FCRaySNP0PPr4nVVhc2bpwJc/SEFDtWzwx4
	m5vt0hPpj3PQt4eKvN
X-Received: by 2002:a17:90b:51c3:b0:3b9:ba83:1545 with SMTP id 98e67ed59e1d1-3bbbb44e525mr24692952a91.22.1798773595832;
        Thu, 31 Dec 2026 19:19:55 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm68360175a91.0.2026.12.31.19.19.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:19:54 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	crofts@kernel.org
Subject: [PATCH v3 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Date: Fri,  1 Jan 2027 11:19:20 +0800
Message-Id: <20270101031921.26689-2-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20270101031921.26689-1-zichun.zhang.dev@gmail.com>
References: <20270101031921.26689-1-zichun.zhang.dev@gmail.com>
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

The BMI423 shares the same power supplies and interrupt pin configuration
as the BMI323. However, the two devices have different register layouts and
are not register-compatible.

Add a separate compatible string for the BMI423.

Signed-off-by: Zhang Zichun <zichun.zhang.dev@gmail.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
index 7bf8294a8f2e..468c4880313d 100644
--- a/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
+++ b/Documentation/devicetree/bindings/iio/imu/bosch,bmi323.yaml
@@ -17,7 +17,9 @@ description:
 
 properties:
   compatible:
-    const: bosch,bmi323
+    enum:
+      - bosch,bmi323
+      - bosch,bmi423
 
   reg:
     maxItems: 1
-- 
2.34.1

