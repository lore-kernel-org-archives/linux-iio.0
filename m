Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798882126;
	b=xyd0UEVX6v83E6dcwjMIWduJos9pGNaTt4rS365w1P5gGvh/+l2iC0bMVOZCjYQCwzvE
	 6tG8VHyN7pHkGEnYPxIpJ5XzBiwGzPtreXKdrtjOcUjQJuW7BfJ9E+DiiXRsdr2bSRhcp
	 gaA3Nz3QEeoVPP+WuRb2CEESYv61EVhfDUhGEBD5TgMXXaZY6QD1FtC+iKN7JKfKGuZLa
	 F0Qu8Fv+dwT1dVxXWJRWTnyJKiRHpgVyIuuiAXCRsoCjxuLoXgSRgydyZ2MkEZ/fOmRDG
	 ggzI1yO4MVSvn2sBlSIKzar5XVpcB3Mo1MCggwu1SnB5PYAwA8N9mPAAq5ZGuVCi72w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798882126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
	b=C+AlLUuwTSCIhJiRMlJrb4F2hu9eUiqDrvBcno8fmB/1HFMDJc48w30BB/mu/rPD+TyJ
	 5xQ+vPbXYPIe97dXiiEpz6w/bViWw5lNpkqS+uzHxQZQQSmW/dvdKXl25LQGgOgGVNuvx
	 H0FZxrIiOEXM1NKfhHGhiUPzIO8FcqjVem69hHkJulF50k12wgcE9pGyzorGr3AkeKmUk
	 3XjWfFGo1TlPOM93i3JLA22YOMKZRzjYYKkMGalJWt+lFGaHosFRV4+zjBv6PquwB5fgn
	 KiLJf1OUegP3BV55pLNUyiUntCBnazIsIEQWDSX6piE6IM9lelSz4cWB/gOQl6cUpYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f77ZJ/zY";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 712C3606A68D
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:28:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 712C3606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f77ZJ/zY
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38adbe81e8dso10905154eec.1
        for <linux-iio@vger.kernel.org>; Sat, 02 Jan 2027 01:28:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798882126; x=1799486926; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
        b=f77ZJ/zYzYaxu0KFEAjB4fHpL3+Wd/PzELYDj5UauVnvVJOyJ+TX3zwLLOYGviiwOQ
         makI+TntyDioSaolrxvtsSEy7EBF2me50acMi/ZLIQK1WmvLHLr3bhdFA2e9EjEfXVBL
         ov82XFBdBcaLp2ZFnMotRNqJIfOXfwH4mJDSWmYTqdBK8ZB2dIkwv83RDgSE0OhhrCx8
         yZ1uvSRZ1KGwDsEGFz5rqNqwFaIMnbsH3rUvTLaf0B7UMP6HBkko+uF3Daret6ETskO6
         YhkgKG3iKYTVA9w8GcbB9BzLRN1VKcyrkknGim/v6xz1Qe1YKTCBI/0t+GNPvcJd99Jp
         AiRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798882126; x=1799486926;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LHrCQswrDkwX3jCbReMXUyLAcPAHGj4OWiFk3QFHijc=;
        b=FnkmXShlQkkHQ9iEPg8kvGqDYGZrReu4md/DGo15EAa+xpeh/1pt/NkFjNLKt11YKh
         kXSin12rBGg+sTwp2nUCklcinVPcMrSsOfZsUm6grkCvFutPtZtHbSkp0zsURI4XRW60
         u1K4QIZJhPFm1Iy/O+D/YaZ6SOX9+s3SEjyeuvUqibvUg9++BXgXzw4AknYNVlINPu+W
         hkPJYBJkGPMVn+1+2STrdIUX2JD/sN5sqSzCje2dlcT+dw2vAILi/dccjM/xGPoBHNuR
         NWaDnl0coZyRqAK5Bwl5wjd7k1xm7B2EdUqEO21zQ7siKbUyTCKPrTn83HjwqrwkKPIT
         3wNA==
X-Forwarded-Encrypted: i=1; AL+hErEk/W/UFrDQ4IFzvc0ImXhIVEPqq2Kx6koTTzL7wKliq7r6Ao46kO3LhvOn+Te1zArREBG9jILjMEE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3Cuy7afx0+jTFRME/LO/GNlxV1tSd5P2WpLKaR6SRcGDFoBNk
	Vf5G0qlWDA0xTa7zMWkfJzLwx7qZ+fctBagXmwagTSuEL3zssyZoQZJk
X-Gm-Gg: AZFdTZf70BJgmKxybjcL8NybVyT3CIGN7BQ/6o1XMgY0YDJbea9eAHoIpEqpUTaSSyf
	4/PJzXHKrd1gv6PtkUDu/0xZ2AkH+hI2BgIsqCFuobxCSzPlqfVHPd6/YmL36BDCL0xlUB2u5aK
	QZL8ERnSfpCA642tbNlGziqUhax4a82KSZpBApyJgj0i5tcFJOTLtwt4M6dKgayegRf4aAZ8Rqp
	wFQCJELhrpllT8jKutDpI2uv2hz8q6COeMzIGgZboPcoj7v8eMtwvjvxGj2ARRFKy6lCk3EhLM2
	WdMfE9IXKl7zdlkJpImwAgJVWObPkZj2wFUCO9yv8GolEys8QRLxBTgeme4HpjDJHF+UYUwCw/k
	U5HAFP/aagsNMjnc6C9Th+KuUsjmG+Ozvx85s7wMPPUDji/o5JfCk7ErcTvReaJDIMyy1qIzdoI
	H9cJ3GekSomDae1n3kjaw6/UHIdAZKF3pMDfQ2neTz+FnxgK8FvW7BmkviYLjVL+UCtfBMFq99z
	V7IoB0++FvZ9TSUZ0MorOG7iG0HfhwOtiPLzdWrlLkTzG0l8kuXpG/QbuH2D/TSz25A43my6OGN
	p6p89srd/XZWwg/uksqmLC4I97HMsHtcF01SX/l8gQWB7Acek5Ym6Jcgt1mFbCSagV8VtExs2/e
	lQk3XVEuBJJ7RPa3GbrlmlXuXoxsfYbWO8kwEsENstjmBZyhMyYLXyW9Ib3s7kK8JdG3XdEw2Xv
	4wdIL7ElF81lyNny2IjoU=
X-Received: by 2002:a05:7300:2389:b0:38d:6b19:fef1 with SMTP id 5a478bee46e88-38d6b1a0784mr18949652eec.6.1798882125531;
        Sat, 02 Jan 2027 01:28:45 -0800 (PST)
Received: from mini.taild15e12.ts.net ([2804:14c:55:497e:24f6:c3d:5912:f4cb])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d0f373596sm111885425eec.16.2027.01.02.01.28.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 02 Jan 2027 01:28:45 -0800 (PST)
From: Gabriel Rondon <grondon@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Maxwell Doose <m32285159@gmail.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 3/3] iio: imu: kmx61: fix runtime PM leak when event and trigger overlap
Date: Sat,  2 Jan 2027 06:28:33 -0300
Message-ID: <20270102092833.58448-4-grondon@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270102092833.58448-1-grondon@gmail.com>
References: <20270102092833.58448-1-grondon@gmail.com>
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

The motion event and the any-motion trigger share an interrupt, and each
takes its own runtime PM reference when enabled. When one of them is
disabled while the other is still on, the interrupt has to stay enabled,
so the function returns early, but it does so without dropping the
reference. The usage count never goes back to 0 and the device no longer
suspends.

Drop the reference in both early return paths.

Fixes: fd3ae7a9f21c ("iio: imu: kmx61: Add support for any motion trigger")
Cc: stable@vger.kernel.org
Signed-off-by: Gabriel Rondon <grondon@gmail.com>
---
 drivers/iio/imu/kmx61.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/imu/kmx61.c b/drivers/iio/imu/kmx61.c
index 8c1826b..daa9a55 100644
--- a/drivers/iio/imu/kmx61.c
+++ b/drivers/iio/imu/kmx61.c
@@ -936,6 +936,7 @@ static int kmx61_write_event_config(struct iio_dev *indio_dev,
 
 	if (!state && data->motion_trig_on) {
 		data->ev_enable_state = false;
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
@@ -1019,6 +1020,7 @@ static int kmx61_data_rdy_trigger_set_state(struct iio_trigger *trig,
 
 	if (!state && data->ev_enable_state && data->motion_trig_on) {
 		data->motion_trig_on = false;
+		pm_runtime_put_autosuspend(&data->client->dev);
 		return ret;
 	}
 
-- 
2.56.1

