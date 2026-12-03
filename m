Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316827;
	b=0C1Gpg86T+k1pAuutJ8ah2/whWcqIgUMMwunytW7UgTRtdBUp1BBly9eEUpu/9zRIF0p
	 8Oejx/sM+WxbSAVox/izrpNqgE84tIAsXcmJjxBcAPcf7KfX5XjZ2dTU5PvWpsGmIna3y
	 UqpWLbWrXrehdsxX2QV4eGvmBm6knEKbXCk9x8ZMN7Arcx/C97EzPuPBgRilwLmhxMHVt
	 vJKiaBwnhx2W+1K8pxLet+5XvcOOP2yFSdXp5IijGnc8mwBZB9YS/m81tbASlHkGPfBrn
	 +SfpMIfmv3DDhfLzb8XG4zwBMmuw6WPI38fMBJwaqpxQKgd5b9gkO2KOPLrZpfbBDLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3cuLEYFUetx3zU+NRyTJUJyzdWvO7Flvc3+FOCip9T8=;
	b=tZafWqY+7I74Ti2dLztepZP3eawJ2c0V1zPHJczszgmd/bq+cbyHzYv8J7HSb+8EeFfh
	 +VoFjDRUIRVMHyl67BeZ+YM8CUjSxfPX7pqmeQhNfNYFxaPwj8E0czR8fDcuK+UMNw/Qz
	 Nzpm/wGHxg+vlGbq5pVacpin3eLhQJqFH1AciG24gM8vjmf360ST92uuwIpUT0Aqk8RmW
	 UxcSwEiKvJ6jlk9A/Qts5XZ60v6LNesaYHR05PWMBKXHCyFswTaYx1I3PEuVRtwajAHNZ
	 qpKc/7hbW1K2qbHM3L3bU0TGGdfOxBkTPqqRERYhgeyDqu9gL/LN0+s0F/rIyvrjU9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTY1kP8L;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790FE606A6B4
	for <linux-iio@vger.kernel.org>; Thu,  3 Dec 2026 16:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 790FE606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nTY1kP8L
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b51a9606e8so20878a91.3
        for <linux-iio@vger.kernel.org>; Thu, 03 Dec 2026 08:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796316827; x=1796921627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3cuLEYFUetx3zU+NRyTJUJyzdWvO7Flvc3+FOCip9T8=;
        b=nTY1kP8LL7kuacSi6s2H1JxJWcD12rSSaWvst81yW8kbZcIiLGI1qsb5PVgaF0jA+D
         c1wdxv6fNt4yAPEWFhFGgtH5vQ41Qz4clJb+CXh6sTuLPu7E46AhtMurg9lsN+zQl8km
         p9CgpesgzgHllXdE2mK/H+dIgydHE33dP0AeqSntNlCFt9ignhdVyZXelPp+2uQywtJ3
         zSGXjvqLOfp5n7jStXyIat3oe9cBDR2RJ6XMcD9USxR/k0xYVD5+EfEkDehJIiNJErxU
         3y3m/GKetddoDHoRVQen2EpQYL+KJ4obziMfYLDITM1u2ZHgFsx7oPn/GHd5Sf+my2dK
         Np0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316827; x=1796921627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3cuLEYFUetx3zU+NRyTJUJyzdWvO7Flvc3+FOCip9T8=;
        b=Ds1wbrRyhHTJ0t8bxBbIp1NrgZh/dYrERLaWWqazZBXZJ0wSVIWAjSJjAjImIt0Vrv
         SEsLVkeRF9DLBhio3UTqDweSC820jbsL3wnnkge0bDRLrUBWZ40SkTIFGrrvtVLJIZTU
         Wql0i3hW/4FJN6Y9vJhV2MbBuGvSAc4941gpgaMlnE5lbIn0kmiR+8mA7uIsXXh7zEPE
         f0VTjMLkDf/mvlfyG5Xs8+9bJUBLGG3EKmmAp28eqkejP8zia6F5frxFfDycvWLwfSsB
         bpPzpECXetrVGoVaCe7dp5S2b6J2cfgJn2XVy2xx0gqDlwR/zMxgksSQu+yFGFarrlR6
         xb1g==
X-Gm-Message-State: APuU4Z8rbcYVR1szw029lazNa1fMD2ebSElBX0Vk4bsmvkIJIi2kkozp
	J8hkY4rYO19/mAPIeg0yYw/MtbckTpltxCq0aaiOc/7I7dMa8zz1upqs
X-Gm-Gg: AZFdTZdmXHNTTSluWDl8EYPjdTpEVPcSYmA5MWhzyXo5Y1BC6KCMImG+o5ByaCW4dbw
	6UkwkAdKCmFcxx9ooS2UTFLdi3GYArydRPQZ0jsDbQW0B4HE9lxFsBGkaBlsObr29oFOCApySI4
	IE2L4QegRHXKybDbulOTr5TsOaiQkaepXU44FMg7tn8vYgwUenH33V7TLiJDGMYHSHxEzeP8MZ7
	0EwsajoWhb3D7JtiTtGxv/Z7A/SUl7epB8sKFcpln+q0dJCGuz634P5dmiRLSHs+OJQOcLULM3c
	2GgxM5t+SI4xqnPiWSxuy2OL7ZOQPdTcfkobNUUk/t/TlkEA11E4H6Bl5/pEYHtG7awKpIR1OJd
	9WbHXtx5gaK6SYbPz+eOwRLYbvoH0bGKt/P80X/9pwkDQZPASDJr64h+Zq6MVKpZ+1+7Of5NlsS
	zaJY5RLiVEmp5aQU4Cc3VPDdn03htCBt8kRhk0ljpItrhV6P4Wmb986TGTHBLaPUHuwNpjdhFTy
	7XbShinwWyUN1acdYQSmCq3VlDpzurb9emsKxnuyF5wxbgMzfzXTCDmP0W+UfQ38sn6kV6gvXeH
	EeUFO5mqRedR3at33KpM4yEz5xEbVOdUBGaiVE1v
X-Received: by 2002:a17:90b:2f07:b0:3b5:a68:297c with SMTP id 98e67ed59e1d1-3b50a689b5cmr31027735a91.66.1796316826526;
        Thu, 03 Dec 2026 08:53:46 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10dadsm5096527a91.5.2026.12.03.08.53.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 08:53:46 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	Kevin Tsai <ktsai@capellamicro.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] iio: light: cm3232: unregister the device before powering it down
Date: Thu,  3 Dec 2026 16:52:52 +0000
Message-ID: <20261203165254.135545-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203165254.135545-1-vineet789thakran@gmail.com>
References: <20261203165254.135545-1-vineet789thakran@gmail.com>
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

cm3232_remove() shuts the sensor down before calling
iio_device_unregister(), so the sysfs attributes stay live for a
window after shutdown. A read of in_illuminance_input in that window
reads the ALS register of a sensor that is shut down, and a write to
in_illuminance_integration_time rewrites the command register from the
cached regs_cmd, which does not have CM3232_CMD_ALS_DISABLE set, and so
turns the sensor back on after remove has shut it down.

Unregister the IIO device first. Once iio_device_unregister() returns,
the sysfs attributes are removed and no IIO callback can run, so the
sensor stays shut down.

Fixes: b84894c7f088 ("iio: Added Capella cm3232 ambient light sensor driver.")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/cm3232.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/cm3232.c b/drivers/iio/light/cm3232.c
index 5f25452633f2..7e81b1c8ce9c 100644
--- a/drivers/iio/light/cm3232.c
+++ b/drivers/iio/light/cm3232.c
@@ -358,10 +358,10 @@ static void cm3232_remove(struct i2c_client *client)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(client);
 
+	iio_device_unregister(indio_dev);
+
 	i2c_smbus_write_byte_data(client, CM3232_REG_ADDR_CMD,
 		CM3232_CMD_ALS_DISABLE);
-
-	iio_device_unregister(indio_dev);
 }
 
 static const struct i2c_device_id cm3232_id[] = {
-- 
2.43.0

