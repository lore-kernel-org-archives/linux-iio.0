Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797697315;
	b=5pdnlpmTkrriXwE35mLXz2XojhNWQQBQqfxoZmgSs0/nThvlUQlrryqj03VAugh7uexH
	 gwlklClNqd2g+TV5LrK7VW2lT1BgjDXL4TF448s1a8oPuTiyGq9LoXWJ5MNWYfGrC0b2w
	 hClUpMI9ULBUUcPY+xr4s1bjb5HSlsN2Pt9SWbIkJQhWv4z0nFtPXNW4OZ8cilrlhVweU
	 qhJAzXqClgv7vyWemiy4O9QoL+TilwF9cT6vf1IjYN+8WMhbEIZ94mGAIFSgX8BsirbiS
	 v8WPgWojuQKaAcH6pwjDXnicINQrZScfLY4u8xDCzrlJfnEK5pU78vFgvqjslCPSSNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797697315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
	b=Q3P88r+XmNO06jJ9pYqwOTada7sLXUe9AXmH6H0sezrqLVskbq8bUyVgDHa9rR3ecZGo
	 hZnJtuAVbmGU1sSFJ5Ql2rc9E7UlONBp9I7HZ48MvZ3/rI91Tm6OIPA3isD2La2xfU7dE
	 YVNN7Dmvtk73vCTI8Fc+9zCOoMDt/Ny1O2tKySvLjCi9kHJDw9jQhvHdRf0N1nivRu3iq
	 SQkeqj6PFp5DgWHHrynhZj27LikQ0/PPipC9XEtXkvzVA9jKfyRhs05tX0wdgAUBp7wJ+
	 strhL/6Nfz9oWJCRqxJlC7TwKWLkjY+VF4Ae7nSCFkIfjbXrIrLoj2H1PphkZTEEMjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE3D2606A333
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE3D2606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=phvMO5rq
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-952e98a9400so951385a.2
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797697314; x=1798302114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=phvMO5rq3SyMEYR+J6HfusKyiCOz/htj79GKhrkPJZ/7mSyvF22368hzMSgKI0Xvb5
         I3ENIdeHlY2YJPebrldcSA4bJ7m8i9GAkw4bO8fh9qk3idU/pIoeCmyaN3Wt9adX3DTs
         8AJ9sQuxYp84o4VzcysRS0dm3mb9O6QwyR8i3H3R9o4DVAusAbS+cq/EizAhHyy9t3rk
         5dRZHqFDz0GS/Jno4GDeLuHEt7WCljVXKvlkFkMUnllxwtQ7yGjU1goiCx/xreHlexu1
         FadDdWFQsi9eHs8Uq5vK32Wc+47+vAHGKiKZtLtAmu92gmhqbmP3/7bA7y9pwq2km+Mc
         UtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797697314; x=1798302114;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XF2qu41LKTUmyjf7572cov9s4JPpizpVS/pggKQ51ek=;
        b=D7WKsxwt4B5lzzoW7gZEO/CcJ/a+avT04e0n8EvEGZf/f/Wgi4h6I1Uc5DWOlXqMWa
         TEVG05h4JnHoYr76l28ZkKnjKnzLWFh2wYEHbbm5bI71L9es68tQE1efBEJQrpQydHcP
         OIu0FgrD7clLPpPslQJmOUrHqCJEEB3h0R44XCQURSfqoVXwx36z/LeFXhQzJbh+I8Aq
         37sM408xsdWvmjW8kP6Zlrw5Dp/SJW8nYSdNWrcinnsSOlpl4/QPWWoS6RVDncmu9kCI
         /wBttjVv/apksAHqogyBHFLaXsEaNsaNPJP9Sqmf0ITtLbelq4fJ80+Uwm2S4uyCUAvu
         3bBA==
X-Forwarded-Encrypted: i=1; AL+hErFWodl8JQ3euyxgsd0mCs3DOxgi+ZbuWcdDWzvZ58LuvYJkd14TK9afjZbfPzDAG8xgDVXPZuUgdLU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4JY9MTg340siu/c6RdlhCnAAnx1vtWhAWBAHnT7+RHBLVaxBX
	+Us40j0rQKahCXE20VachCnHQ9qhBb1pRvc9OEXA7CuKmWh3meVLcIvO
X-Gm-Gg: AZFdTZfFwk/7X1Hk4kxz9oMST5tXSWqAq6/Ywbhhj50OiQuDOdgvsn1LLrxZm6sOeer
	cmhyIVNPd9rCZPELX6zlBD5p4opdVbRMhE5CfhNLDKxTWTEmI2JXtJ6RzPJrOSsFxWm3CAkfdEb
	6ISNxackRoG97NjxxxT2HQzCHjR4OSKzoDLT1WZ3bTggHZuOWYQG4agMb3UEUBEOM9LCJfWXTa7
	lWGrYJv5sNXcAJpNKV9wV22Xy8S/TnAS/uGJOMLD7d+zhT7SRC69jhd76soAJgwXTe+WHx9K6vv
	nbo65Do5976HdfzqzhENjE7L6Ivjn27o9WUROFT+b9+MMInPLez8NtCf9g8ZM/iYH+IFD/Vh37b
	QIIxPIc8eeOEnVBnDziNLPKQiTXD+F9lu1S0+ajtzAHZSa20LvVQMDCaCQdeCF3A+/RLpdIiyDw
	mxOMUdQG+3DQQ5evIz5vl/Ora68MDkkBrRVZx9Ew2mWhCJ/buAvzFeiCxq4+4n2p6lfQQUmB0yq
	pNdTR0cPZLR5vH6U2DTf2+K81f1Ei6y5MfFKTIQqL+hrd+o7YwYm7LIYwrleFUHvAzThwEFkol4
	OxaY01Vu/MUf13n+FRrwWf+5vkSW7rY6D50ANfboCztRfzw10Tf7knvDTPCNIr/JTsmVYzbIHe5
	+
X-Received: by 2002:a05:620a:40c7:b0:93f:34b0:4880 with SMTP id af79cd13be357-951dd4bd992mr386884485a.22.1797697313589;
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
Received: from debian.tfbnw.net ([2620:10d:c091:400::4:1ffe])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc350e64sm156636885a.5.2026.12.19.08.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:21:53 -0800 (PST)
From: Pablo Mazzini <pmazzini@gmail.com>
To: Guenter Roeck <linux@roeck-us.net>,
	Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>,
	Lee Jones <lee@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Andreas Kemnade <andreas@kemnade.info>,
	Alistair Francis <alistair@alistair23.me>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-hwmon@vger.kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	mfd@lists.linux.dev,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH 3/3] dt-bindings: regulator: silergy,sy7636a: add #io-channel-cells
Date: Sat, 19 Dec 2026 16:21:02 +0000
Message-ID: <20261219162102.25791-4-pmazzini@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261219162102.25791-1-pmazzini@gmail.com>
References: <20261219162102.25791-1-pmazzini@gmail.com>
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

The SY7636A measures the panel temperature, which a display driver
needs to pick its waveforms. Let it reference the sensor as an IIO
channel.

Signed-off-by: Pablo Mazzini <pmazzini@gmail.com>
---
For the regulator tree, on top of patch 1.

 .../devicetree/bindings/regulator/silergy,sy7636a.yaml        | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
index 06164d6191cd..a2e386e74907 100644
--- a/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
+++ b/Documentation/devicetree/bindings/regulator/silergy,sy7636a.yaml
@@ -27,6 +27,9 @@ properties:
   '#thermal-sensor-cells':
     const: 0
 
+  '#io-channel-cells':
+    const: 0
+
   epd-pwr-good-gpios:
     description:
       Specifying the power good GPIOs.
@@ -82,6 +85,7 @@ examples:
         pinctrl-names = "default";
         pinctrl-0 = <&pinctrl_epdpmic>;
         #thermal-sensor-cells = <0>;
+        #io-channel-cells = <0>;
 
         regulators {
           reg_epdpmic: vcom {
-- 
2.53.1

