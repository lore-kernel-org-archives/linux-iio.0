Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969287;
	b=IEL568UXdhsi4HAW53XeOyyf80GuBXTiPYnrgyzS+5xwvJ9fxpLhI3/vTgFOiGgPic3A
	 iCH7QnLYio5h+yF9VNRTOXRCOqmB2VzwLxqQC07gGtf+qo8KIaFlpdt12yAKOxC++SjB6
	 FBzJBjFpbxYeoos0Pxs9Sf7nhMrSuJtM3aRKH13OrcBNEMyiuV9ovAIW6A2B3OLf9Ay7o
	 iryQv2A3vTdA2vDI3DUExYIYGVP3AQNaAxBFiuMdwRReEchKQGrbw8DJxzMCl1I7I8ifL
	 Veo8lzFGVFikM3TcE1IUMw7wNF1cIcGAOyijZVzoAif7p86ub+iS2LLHRU0U8d7Ql1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dEzovnbsQgrxSnE7b0Xvup5ijipxOT4ppqYK7S/KhdM=;
	b=fdslavCkltjhV6bjV3Rm6AKytaFSJV/tuVxiUdlx4n9UDT8pnekFMsWGc1MrKynItt6i
	 AsUPidothik/GE9G4ta1ViPlqRKn4agc3mWRF8owMYNT9NEtSLjxixOQHl8U/dVkj8gJp
	 oNxykETJyWh5pcdfTwnosWbG7J7+6CcNl0WfwN898FcAdQ4DuZT5x1F4zmCFPZgvhHNlf
	 v+zDomXZDzxjQvyvStlGExq+FQTBqGYrtb1BFProIhPtNE5W8SQ7NMt/k2TNvLuaJXLK6
	 rCEaDO1G09aV7fIb7sAuuP3CKUh3rsWpNlBQqvBrb8V8EXFBlwmpWTAvxGAoRDfUqCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EupjupVE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54E96606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:08:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 54E96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EupjupVE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f402a5e13bso4252325ad.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:08:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969287; x=1797574087; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dEzovnbsQgrxSnE7b0Xvup5ijipxOT4ppqYK7S/KhdM=;
        b=EupjupVERlj73uYzmmtGdIC6b0al/snOd1kjKFWHtQiCfTdjuXSnia5/qkRMgG8jkO
         +KqkUo+amzmjUn/xtmvx63j3woIQfKBG2yo/CzpQW/vplbV60BvTG67YFquk8SjulT6u
         yz1+x/Qx8XRN6Q+KznA31thiojMQ+wAAtIsw4t5iTLa5Ygtu5Uv4EsndZAXD8EVPwW0W
         tCN6FaqZaOc2TVJoWMelzGAAlttVvuifL4ShCx//AhgUuyIS9ekz+ObJRw3XBEcyK0g8
         iMX27SEAMRunZHub2s2zcVXL+eeCZMYPnzDTwQPntVWTdN1LbGCQViQOjhUSBwqfUU9M
         dxhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969287; x=1797574087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dEzovnbsQgrxSnE7b0Xvup5ijipxOT4ppqYK7S/KhdM=;
        b=o1+4j4qKrb9zqsRCnX2yuYQQrkBffbwXO97Mwp5LmF1pj9YQhZkHp1SJmBjzZel6P9
         h4Sagj30r3PSrHrxAeKK3Tv22A+Mvs/2W29gr8ly7nOEdVjHgmKB91VLc1CLGWeSGexW
         l58QpbozDe5oN3ZWayahTcFQ/MlUI5p1JcPEIFZ4UXU/oSUQz9fqbYVRuLGPIOUuO5Nz
         ZUDtxr0IkO9vn0cR5RIf7IQA/n16TBgm5OEimklRDupYoJ4plJoLRxBR1yYT2jZiHUNe
         EZaRhGOXF5IglTCMqWtsmF/zcZvx5Su/Q4lCSjQmTeYmpsSxgeEJBMPoTfHUZb/f/sM1
         CXiA==
X-Forwarded-Encrypted: i=1; AL+hErGGRB3iuXHwnG0qB69Xx+773y4Jyk1UEtqnFtvXH0LSnG7Vzv+iZAD/ubn6OZTxj3dShEUDjEA8SrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFexw4iCc4kjakXwr9BLhCseu44etsfZJfBAvl2V3Y/nrlifDb/
	gGaP7qsp/dI1D/GWRtaN6NzOEUABgAMxQerHOhgw24eZ0gyj0lD1rjQr
X-Gm-Gg: AZFdTZfjodlFcBmSTiWzlZZNiWmKZNanxayeaPzH2DAcbxmu4XpUXcQaiisgSjMIW+3
	D5bbygFJoxLaD1GUI4Kidju4IUcwTPoBYZgB3L3yRc/EsOT289DEFwfsYILwXfGLDhoryEqN7ku
	7PIrUK4do9TDkONz7lrKEuSAGPahXYvCds5szxT7xwjcYvD0hoR7ZpUcoVO37cg/eMASAEicKpd
	BtIeMt7SpXVaidLKQugmb7/bFZ86uyvDrbaggpxsI4+6PpMYqY3wEY2E9dom2zlsshlD5bsP8ea
	n9nHZnj+MjeJhFS19LQuJoBxVqBnTgVpP2nYKry8YFjZaEni1/WVBgheU9Tqsj9h5I3qZnxkf3I
	TsL3PlGXsdERXl5EMKVp/dUpwzhgx9Awf4fc3hZkhjqJcCpw6DnX1s7Ls483GpcNoC8IXQmQmTc
	5BKWhivUAVl3zmb7tyIetlUnhybDgBlsQAEv5nwRJN1S01y8pVcflDHbhVHxatCtQ6pHVZjFYOD
	bF/tOpA3GfqdYsnb/ivwgYysLNxAu7O00tIpcvlZGHPNjhGUVjzwTpCKm/vuHxmfHXPtjIRydiz
	TyQ5ZbjIt2SUpAEc3uvAzKk8L0meuOVGPdOPJjxeL6IRDD+6xJgrCosDKYRRAEMpVjsMImYbzaN
	YOvM=
X-Received: by 2002:a17:90b:17cb:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8ba6dafd5mr1366291a91.13.1796969286629;
        Thu, 10 Dec 2026 22:08:06 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:06 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v7 07/11] iio: adc: ti-ads1015: drop unneeded < 0 error checks
Date: Fri, 11 Dec 2026 11:37:11 +0530
Message-Id: <20261211060715.22557-8-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

The devm_iio_triggered_buffer_setup() function returns 0 on
success and a negative error code on failure.

Use a simple boolean check instead of explicitly checking
for a negative return value.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 2190a2cbf027c..96872d50fc20c 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -1009,7 +1009,7 @@ static int ads1015_probe(struct i2c_client *client)
 	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
 					      ads1015_trigger_handler,
 					      &ads1015_buffer_setup_ops);
-	if (ret < 0)
+	if (ret)
 		return dev_err_probe(dev, ret,
 				     "iio triggered buffer setup failed\n");
 
-- 
2.39.5

