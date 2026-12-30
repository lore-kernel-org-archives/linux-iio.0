Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604820;
	b=BBzys0r7k/xrRjPsSyhBLbUzXtAqCGWDaofL23IxnNZS4q5mX8ACfXX8HnW57CrVeeXI
	 wYcEeIQzVZMKIqqqASDGxgsP3OTtIjGjIhkx09AiPkOscHsYbyk9hf0KwTMDIFAlswXJe
	 EeBYLouw6y8FoqmA5ACjsRg/6EkviihX0er/8aoY3VpMSeVgwHA351rDGlVQhFMPbo1bf
	 bNTNMD+dq8qb+JFpKYBMuCFMy8KCtmRlr82ftaXExBMzyIXqhfL31R7jqOK+/R7XYxm2v
	 v04U0pwCVyKSErlf0HyTCdY0nyTxzool0RVdY/EnWMcnapzx7vy+K4Er9NK/NLqtYhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
	b=jarL8sQMaqlJ7j8nmjKf8NIKGM9mW4RMfjDAIIP61Aj0t8IIgO1PqVoU4CHak138EkAN
	 4Ek+gktpSTWBcTE+nYr2OWkBZCac0XQ8nBPZs9DU2YTOT7PJrg4QiyaFAg28J9q3XCd6m
	 5DpGIdSw7653tFfoIDSuFCohtEouTl0/fBT8QLup1PnUVUUUC+WTd9o7+KyBtt2mVnjSb
	 wb8UoSoIvVLJ9ZtiAy0LRhQ8127MleBISBge64khlYpFY5j3k0WOQqnssE7bfKtwGzDBz
	 RggzKk+gjlI5L+vHjbsj1nQw3ZxfWouAM5W+laNN0dHU7dBMQ90Le5NTTRl0MH+8Pcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARs6u7Vr;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 259F7606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 04:27:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 259F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ARs6u7Vr
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3bbb040e424so3303457a91.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 20:27:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604819; x=1799209619; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=ARs6u7VrXNi/h+f1iqgLMv8Y9EUktlUaQ89kmnjmNICZIWyEgWNZEpJOgIKOXeqc+E
         nrr8Or/I9QjIT4HsMvdcqIXqc/2O1desIGzo1Vqsmup4mAp5Kqqlg+WR/QEsThtaPH/R
         A5tvpzxCmF2GHtj9naT/eutspCRG8WQMaVzO28QT4g/D4tok4VZEAv8azjG1387kNwP/
         AiX1L3Q1/3wigGJ2QgeR+sKBm2qovrWGmOztzlT+g2pwhmZCqsnfmlP9BVS/lB1iBTbb
         C8T/EdBcefvTiAoO7vxY8rj6F1kwXKpz0KccGqL+4XhW29JSsd5qqRzhoKGI4o/vXdAh
         Xu7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604819; x=1799209619;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SucmHK9y7jouoCUPUHj8aHMaPbpXsxTbhmwxCWwbelw=;
        b=hxXGyu/7zDhukRWL7+5EbygAQAIpFRpzfGZoxSU5qGT4FZi5c8flmndKpJ9lXVH64P
         Y4J6IYGExXIPCxG/4jlZLwc/YszkrGfNPgJOLvo/3EbIS8z/B60YtuAeQQ+OE95yp+cp
         PQIc3TesKK7qwP9HzmW/HDE3LU12gyEdo6soIFrNtIodbhnq7b61oLrTzgmsboxUHnZx
         F7qqAY7aPWLktfpnloMPD7sinm5fVtcAXAOsKtWusm70hrns9JHznAEeJGcciZ0AP9GV
         S9FNV3/Qr3WCm7dOuscLz7PBM0M4sTZfwN6h3R+g+VfaJR4rFVKjfHe35e2Vy/8jhiS1
         j4lA==
X-Forwarded-Encrypted: i=1; AL+hErFTVIj7O7uyrzUVb3egmwR6m2AhMCMhjD5h7Ry+2u+jwgEAIwKg6HQ1MNpmotzX38d/55xG+UqiDu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmiVwT7dkXdB21OJJot4GPSQem0IrKLylw1qAY8FTMGCw0qPvt
	y8nOGB7/VzF3l0gAp23UCnAntR70Pf6xGN4rN5QY9BbIF/rAzlwwAP0H
X-Gm-Gg: AZFdTZeCHMpfX+89UEozZ+/ZNRnNiWrXQIvlGO2CbnPvcquVWa+fZcdHh2XoXdYLyng
	uB431ao+oelx8IcLJubYvS8VixpKBR/92o4bjuAjRwvqJLA3DiJyRjUV/Iwn8OH7fdTh8ttEA/A
	3yJO95VffwQn6icr4jK7IJFbqBH+jOlDPsKAILTXSnIR3OHKmFjDxHqAUFt97oI8YmMcJ9adzGo
	JS+SxqZqIcxie9t2ZwpKX+Qox1g9A0/ancpjuCVpszLO4T4KGpgwQg4u29VOjMCLmPFYXIp2lTC
	E+WKv8FT6Fqfqvk1AacYRBzQWJ1RpKLRTqJhWXYogXU8o+4k1VVhNH3w6Sc1Bv3eHD9WWzVq0Rx
	IlmIQfLw9PJslFnr1QEhkpyUMCFVqeLZP2f9Phq4PaeP6rYsF3B0k8Vym6zuWiroeZL7RkYra9E
	7aO957BPz1p8rSih+Yd/uNe9vcVPq7xV2sfjWWqzFPSZ89HX2z8AFQVH4bCyXXHWzHs6Ar10+EH
	zfawB/EojfjSLtwarF7FiLjGwt4/oy3crvdjOaFR9lRG93II0jf1FjXisE4B/LCBb7PNym2al7O
	gyT4OFLFZDgBrv6LjqPpi39wna0lnLN+uzT16uCHf0NghayMIcI1KyxJTkjIFbZhZ7ahnEd9POK
	5TrtbKJvcUIMf1cbe+pIMzN4vrMpPKOIR2Yx8foHUjNlNhBHUrpS+8XzeCXazZOdld4Vd1boFO7
	bl9aRkwzimJyuH
X-Received: by 2002:a17:90b:4c81:b0:3bc:787b:30bb with SMTP id 98e67ed59e1d1-3bc787b3225mr7588803a91.42.1798604819450;
        Tue, 29 Dec 2026 20:26:59 -0800 (PST)
Received: from localhost.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm57114051a91.10.2026.12.29.20.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:26:59 -0800 (PST)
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
	devicetree@vger.kernel.org
Subject: [PATCH v2 1/2] dt-bindings: iio: imu: bmi323: Add Bosch BMI423
Date: Wed, 30 Dec 2026 12:26:33 +0800
Message-Id: <20261230042634.107495-2-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
References: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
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

