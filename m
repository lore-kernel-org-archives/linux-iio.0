Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938133;
	b=R7xSWWPI0c2t4TOpU0xO37nf1K9FJ+7/G92ZosBT+yLJtI550x6lgNxwGajaE14xg0DD
	 yda5e6auh505mJYzzCzEMEQWub43/Gepyxsh82PsaOidE9doQ3+lWzTaF2R2GxfORAtOS
	 zF1u0KG7Cau7UGTbr9lBYYQbxKfCG8VMN2tRFO4tRXoUzxB7YJwDCD90Pl+3GH8K1DijJ
	 bsDAE7BiA8yi4O2R2mlzxTkd97KD1KdPP29jZKd6Eat/CwpzBvpUERUC9omKiw41mFWv1
	 xL5cyujxgwC1agUcIJIDi5HKFYna48DNdesQN6WrAloljM1HDj5fErYjJCrwCJrZwuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938133;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=htQU3tKU7p5+sR8EPdRlWBLM8MgmmxKeKog10N+jPhM=;
	b=ohbkRebddP+MKfkDUiOzx2kEW3Kdv01PzAg3QlhdPm+D9GGzG/6awCH9NKY+ELf48Naq
	 MD5Hf6a8f6jNRnYu2jwZHiQiS3MC3ub4d29zQbfie+s7JurG9jNaSJvyi9ip4WPLTwhGB
	 WUghvI2U4qNwt9vEOoBuH4Kz3otPYuELTm21RooQSAetp1ICrxtv/E2uYn9Svzwr3mhg9
	 KssSAwSYDSGvdYT1TM0/iNGgDc2FbTAxq+St9ZSJoZdD850mOufO0WtlQWW3V64e669zC
	 JcWcdLE3YBTKFfUGd0XHIkQ56MlMnUEtySi94Pa1qx+UppUZBOEfPGdh18nt7iXt4/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuYiNhKI;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 246A4606A31D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 21:28:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 246A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GuYiNhKI
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1525052a1so156422a12.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 13:28:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796938132; x=1797542932; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=htQU3tKU7p5+sR8EPdRlWBLM8MgmmxKeKog10N+jPhM=;
        b=GuYiNhKIGwT9dzITdO89Uzu6D/rNS6oVeLif/4t3qx5zcBL7fnutzYI5VHjmYPcfyi
         jNVW4zq2KyOmy3y7EHR2HqhehrC115+S3htvn75VEoZiLI9NbVoiLr7458jb0mnOzJhJ
         0lOL4CUiRjq7yWOzA7mqJD0vn6BRTffV4HOqqO402y9XIYWD1Y3FYY6W3xlqtzqlAS9k
         2As+zznj0GY60gPdhHSJaFasTOSDJJ+Qt+FhpL5nTN/B+Ug06ZFWxv15WMKgfuVliJBx
         6PzdQGNOuzKw3gJ+BDaWVNK8+0zhaHpiLDHwDniLffzE6rVJoppVvkVOksiNhAmgCmWK
         l0Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938132; x=1797542932;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=htQU3tKU7p5+sR8EPdRlWBLM8MgmmxKeKog10N+jPhM=;
        b=Tak47Absj0J5xM6B7ET67WLaRX/LoToasGhilpCgDLw01L0pvDwLjyTa0SSorXNNpq
         nBAJK2WqC8OVql5UfavqppufNbuumKxydNV7ft9142AC7okyEsKirPvtr2Zi/rOl34xA
         IHb41oMTdhhUWHXOA620gsnO/TLfyD1TlAHHUmf4/BWdOHTVI4N1yzJqmDUDBGXrpghF
         uhZvHOCFvOeBAC0Qo6Bktw7upVSdI+qI0a4l514erCPd7lAocs0JkgdRQlUkLVwamVZX
         qGKGVHJmOwbiqzdAfxEwPoZch2ZeXxAsSUm153Q5hZl8EQfO8OfAVFLWzTGOQHk1bO9b
         OT8w==
X-Forwarded-Encrypted: i=1; AL+hErHEUeoqJEEkYO30yozaZj4pU1rog6gyt5oSleXW9nFGPnzKSxdBgWjBGnREfFuCSPRSKoxsgcnH72s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFAALbvf4Nz5IuuxgoUlZX5/hiXmu5oJFV+y8ibPgg/15874U/
	TrXBiyZLFjztZGT5p/xD79ApQvtNVGonKqPuHbuBrNfxfi6e/jlXW0b3L9B3hm13Xd8=
X-Gm-Gg: AZFdTZdki0LMuHcSzFJH+/FIox6HXu+mIDaaOs+vMlhNh81qVBPYVgU9fGGJ36fUoxL
	XbyUQbznVxBg1PTJImm4jMXZ3cBvmPfvRSVSamUfOE4C4QHWvg7xexPhIiy0TJVzKYkbkkufoz0
	bPocAogySd3e6T5YeonxCWAWqhlAha8aRsrSb45l6eL9/1DBXegb/wQl817fUmlBkdsJsyH8JQb
	DsGiUtNSyTjYHeRonmYu2r0RWncHq0qGVRG+KpA0mw5lRGhwR6w767BDA0PsP8NEQXY3GLVmxNv
	gYe00pOVkAB9ehZE+M3ZBTB2+316hIYNLybouViJuU4yCGGgKDKee/sPsZdopvtMQpvNGIP1G9x
	zGwVwMlfC7OshhB5g2WxG1mMClu5xM81iizNbewxqtAc/ihN1Jtimx4UNMSCw/WvjYRgjpdg09g
	xx2olEBjc4ZrBlYClhz8z0/6WsIy7fVakSPe4h1CO4jOOndytlSWyhzQH4HB6YLW8K/5iurC/QW
	TDsoX8o4zbtQaO2TZcoRjmwIMIYhsQ3C6SF+rI0lQMTXVsdNEO4NocW6T881OfSDmP+G/EJWlng
	c8CWDx+k9UP1s4cS9sZhf4AnhdLN1iw7TP3G07Nf1idzixkBTNYG+tbGAQ/WZFPCtFvCFCjXYVd
	zfUtiGsja8i+2a5LAaO5+cvP+4nISeCk=
X-Received: by 2002:a17:902:e790:b0:2f1:9d4e:15ec with SMTP id d9443c01a7336-2f47ba06348mr5809275ad.41.1796938132397;
        Thu, 10 Dec 2026 13:28:52 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm1451615ad.54.2026.12.10.13.28.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:28:50 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v3 0/6] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Date: Thu, 10 Dec 2026 21:28:17 +0000
Message-Id: <20261210-b4-max5481-cleanups-v1-0-3a00f695be41@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWM0QqDMAwAf0XyvEBTq8h+ZewhdnHL2Dpppgjiv
 6/Txzu4W8EkqxicqxWyzGr6SQXoVEF8cLoL6q0weOdb8uSwD/jmpQkdYXwJp2k07DiwtORiPTR
 QyjHLoMt+vcBcw/VwNvVPid//DrbtB1RiGEh7AAAA
X-Change-ID: 20261210-b4-max5481-cleanups-8a4ae610c3f5
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>, 
 linux-iio@vger.kernel.org, Siratul Islam <siratul.islam@linux.dev>
X-Mailer: b4 0.16.0

Serialize SPI transfers with a mutex, clean up headers, and avoid NULL
spi_device_id dereferences when instantiated via firmware nodes.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
Changes in v3:
- Restore Reviewed-by tag on patch 1.
- Fix patch 2 commit message to match the header grouping change.
- Apply full IWYU header cleanup in patch 3.
- Split match data changes into three patches (drop enum, add chip name
  to config struct, and use spi_get_device_match_data()).
- Link to v2: https://lore.kernel.org/all/20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com/

To: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org

---
Oscar Alejandro Sánchez Lucero (6):
      iio: potentiometer: max5481: Protect DMA buffer with a mutex
      iio: potentiometer: max5481: Group IIO headers separately
      iio: potentiometer: max5481: Follow IWYU principle for header includes
      iio: potentiometer: max5481: Drop variant enum and use individual config structs
      iio: potentiometer: max5481: Store chip name in configuration struct
      iio: potentiometer: max5481: Use spi_get_device_match_data()

 drivers/iio/potentiometer/max5481.c | 74 +++++++++++++++++++++++--------------
 1 file changed, 47 insertions(+), 27 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261210-b4-max5481-cleanups-8a4ae610c3f5

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

