Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608116;
	b=f2e6VDfrz8xp9V7zDPqtZKCo+aYb74KDawKl+ozOOG3Qp94nxWuGEKijsMS962jx2Zm/
	 jGb54z2yh/79orm577HCbV50jOAs9AGa+PhF7hIQ4UE0bOyVbesUWGVLdZ9TwSj12N2Ab
	 IbrfqoS96F4s4swuju2uizLf6ASpjuvBNytCovNWHiIiYVDbzdScav1/DVlbkmhQg5hjJ
	 Zlb97I5Xxq5nkmYRnj600/mXQ9PcygxcihkL3EzhBas0SwKdxA0Y5y2l0a5SjZvwUJE2/
	 gedPJS7svhsp/SI9/7hD+ogsRrNOQiewyKXI+4+K3B5lD+6VZLd+1f5MAwu2fdA6e9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608116;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WyA6yO6LePVy0TS8+r88Ws0nwtPsN+WNo0szh9ubZKM=;
	b=EOgH7/r2CUi+0/LblH3zua8gYFhxH/63zO8m2dGcvZlYXHkKcDPctDr+XJxxWM6cUPK0
	 XlikJjPcMQsXZmaKnIvC6Ifsh1rM4WuAjeN4lPGf198PDg85yv54vOnXFCTcYYXz/EX3p
	 4EwH0bo2VUq4OgfKwYgZcjIlLdf590Ks7uI8PpMFKTAA2Fm0mY6MMJFOAqggv47v5BRGf
	 gz0/nyN5NCJeQiq9Yol+rOj9tfbepOzf462w+4Bb5Tgt7d1kDKjNH0NCk428IHeTNa9hk
	 2vusnImzyYe0IAK4nOm4ssSn1mGk34nGCSthbT83pLVdhOTgXZ8uVfKQGDa1mdhgjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="WT/4/OnK";
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CADDF606A686
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 05:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CADDF606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WT/4/OnK
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-866d2f23036so3141408a34.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 21:21:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608115; x=1799212915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WyA6yO6LePVy0TS8+r88Ws0nwtPsN+WNo0szh9ubZKM=;
        b=WT/4/OnKg+bGhi3GsbuTS4sNIk9GJI45WLaoMwOX6YfFZw3P61Mo5Ke4GNWyNyHTla
         v2BG568240n529UkfKSsuzD7l5CPi/D6SB1SSzKxTFTMy+BAvBiax/5NP9Yl7GuyxxJY
         PmQs5jXTcixqMYPLeFoqAvlDk2/bEt66Gw5m1gbnpfBq8qlosuZ/hp1PLOhN+3GKbAEv
         Mh0YeVzhO/xrhyh+AGc5PjNLy6p/dwiEwhtBdj62cx3MnHiMYEsJE2X4uQC29whdBVoj
         WLEn4hMAeTNTM8EMI2l0tfux0rszkoGsxKwAxzFc/3VZsZhimBxufZ0iOAc0N25lbN4A
         3itg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608115; x=1799212915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=WyA6yO6LePVy0TS8+r88Ws0nwtPsN+WNo0szh9ubZKM=;
        b=1egcLz1/MK7ISODnMuJq+b4tSbw+fMBBrEoo7De0EK3SisC+fdHhjJlaE2NYgFopPa
         6YZZci2/pSTgTsc23xuP2pdrEMUd4XPr5OJ/z9HIpk98RHdrSdJXM+oANQXyefzkelKo
         23l4MkpzGRX0D6OAr0e+v3HiGW4muMGFu1WXAISrMeGHzHPvkDyOd2sRJLI/9xRAOUHZ
         85WoLmRAQ3JTApRDLCNd6o9zC02QoQryUAMzCDs26Ocw2kpcER69Gw9dQRdTBxd0Ldta
         4HEZoTIPmdkW/XTxD5MwLV8LUO3entXtOFGibtjK6Tg1G+UMT0YCc702HwNYJ5+x/MaA
         si1w==
X-Forwarded-Encrypted: i=1; AL+hErGG66aac8Xeqk8+szWNx79PBgh9yxTiNiH5wnt6vJC4q8PD8r53PJqJIb9sXTGl8k+5qrP85bq0bX0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEiqQ4yhdwoVM192S41XeMV0loio7TimwF02FBm+Uo7iLoaLiN+
	KBNRr7lMPmy8y+gECwCMphO0WoYxZz37LMtEozUVDBhBqnqmvuRz8m21
X-Gm-Gg: AZFdTZf/i2Iqs5QWDM2znvE5eeQIgADC16eiAUY+Lxbwhg/LW40TkjuANvG1vKl0I9x
	HcAXVpuQ9hw2X4V2UURfQyo9YRlqp27l8kivnjQWfcvhu0ZEQxd2hqwyoU0/f9i0+HQQADP6vjf
	Nq+nr+04O044cEkZRnltXXW4ZdAowKDrJLxLN+RF3rbvKyzzrFnGm1WBaDuo/xb5iROVbncRvwb
	SMB/rQe6gdagndt6FfHPbLaVbRnXUJyC57lgM/qHoPkY9WCLCe5uA5BVjsjiJ1kvTNaRZjyoIb+
	S61rSfY3Xlx/fYbcQySqV4+/9+sh+HKOdchGnF2vvbPMIPMDaxAIoX/gRXvj00geIgHBMS/EJ1M
	aw54rQ5PuTVqr9NTEB/OimwxGDLnBVfNmlpgCiU25wh6vCf4o0PJm/C84aK3eXpZsvJwjVYL2lB
	4FSNF+Viu3jP5CBrAAEPYX4NRmq5XNURtk/h9dvhZpY0zJ3KP74ERjQ6D336TeGlTvNQMovhAZq
	lZGzrN9hX6Zezgbxb6PwWyczR3pyHkH6yjOTrfCnICiN+w0Bi2JUtzc7NcMfOeyz4IF4wdv7FQJ
	xs+tf3fnl3Guj2Z7NzkK8+ubi/tHcMJtwlJHUkRNH6TxWKR3ZXRElZvwj4DGRrIuFhGSNsyjkyG
	c29lDBDNKRrxtkT1B3ld8Uawcql6vv0UY3HqweWVq4zyI1D4ICuqdKjIdjSBSF3XzIyg/M9LkyS
	dWomKuHIQbHm8x
X-Received: by 2002:a05:6830:2709:b0:866:670a:c42d with SMTP id 46e09a7af769-8667b50e03fmr19145991a34.29.1798608114819;
        Tue, 29 Dec 2026 21:21:54 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm32576098a34.17.2026.12.29.21.21.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:54 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 2/2] iio: temperature: mlx90614: Disable runtime PM on registration failure
Date: Wed, 30 Dec 2026 05:21:42 +0000
Message-ID: <20261230052143.663096-6-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052143.663096-4-oss.patchbox@gmail.com>
References: <20261230052143.663096-4-oss.patchbox@gmail.com>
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

With a wakeup GPIO, probe enables runtime PM before it registers the
device. When the registration fails, runtime PM stays enabled, so the next
probe of the device warns about an unbalanced pm_runtime_enable().

Disable it and put the sensor back to sleep, as remove() does.

Fixes: eb4b07dae4d4 ("iio: mlx90614: Add power management")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/iio/temperature/mlx90614.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/temperature/mlx90614.c b/drivers/iio/temperature/mlx90614.c
index 4f79da1f905e..e988a4faa681 100644
--- a/drivers/iio/temperature/mlx90614.c
+++ b/drivers/iio/temperature/mlx90614.c
@@ -627,7 +627,15 @@ static int mlx90614_probe(struct i2c_client *client)
 		pm_runtime_enable(&client->dev);
 	}
 
-	return iio_device_register(indio_dev);
+	ret = iio_device_register(indio_dev);
+	if (ret && data->wakeup_gpio) {
+		pm_runtime_disable(&client->dev);
+		if (!pm_runtime_status_suspended(&client->dev))
+			mlx90614_sleep(data);
+		pm_runtime_set_suspended(&client->dev);
+	}
+
+	return ret;
 }
 
 static void mlx90614_remove(struct i2c_client *client)
-- 
2.56.1

