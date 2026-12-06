Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551415;
	b=AqYCP9vrvKTl/2U8Lj5LnnS8cTmQzVcHw7njpKgXwy1vE3a2YO85AV7VxDH2nt9QTCqM
	 pNAWz+xTuaQDPZef4CK1eW1J32q0sbna+M2P3hr8SjIdP/Kmb4wKVq0gC6yO5Y2phk8cS
	 m97b0tl3tcU71lLYFWD2wmN2/H7flQbBfVsklb1L1hNU0sjQ3bfbKj/chHR3Y0cAF6ybx
	 jtoaNL4HTGcm9sbHunyjLL1DcM67PUIQZOmrwXwG4fkkT9VGAcSJ8/SzjOB57qRBGZexf
	 BmwpZfU9lxSMEIRinLs+iRQ5rAsgUZyOxEDs7PSix3gDI0z4YcIohULeiPBj5+qxIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8DmuZAQQA2xjhZUzUXRmc8r4EU3pwnb2oerE5z9bxDA=;
	b=HAD9Gz4qDuCYv4A0tFRU/POxUQFySMtd/G9xZiEO3ky7BuUdfF7xjrvapwhjolVRKahT
	 d1aFOoIpR14nPkIiePHaHoVdW6ExKMjk36ar9EdoIv0O0RngwTPMBHZaQN+tLJjDwYACv
	 1XA4gWDnUFHJq/O6DTaKCTVknFDDVfAAtcH3h/BaowJA2GYLJau5qFoj/UxKZRLOL4KuM
	 fl/OSk/G/Q+tFQ84d7Xjex8bYH5acOtOhMFhYxIr6jIxyLC+XW9CV14Tt+fjU1m0ReoeV
	 GVtC2mGYbBQMIzYJEv63Wi5701qKUA6nsFnBq65CulVvVlPXyWqN6H4Ru6KId2ikBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a162g6Lp;
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A05606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A05606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a162g6Lp
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff83e1c17so20342891fa.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551413; x=1797156213; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8DmuZAQQA2xjhZUzUXRmc8r4EU3pwnb2oerE5z9bxDA=;
        b=a162g6LpY/bB/eWuWQRT++NLiGp9Cjax8kHDjnjeNDY8DnFfc+iEbjCjo+We8ijqXb
         cq/n9BFoco6LiB7kqwD85Oy356oQ5oHwxVUKkU3G0ta27+lVj7sObmo8ZVJmyfbZCBvc
         GwmmHs85YRHQOOWALSDyiMh7lXuj/124pVkaZZydpYwhOGXkE/cHXLy3gbasey0UiAhk
         BJNxO7Fllyb1dulXGEB6jCzaSRqtmp7glBJCmM3fopBghZBNjsmzbr86dgT2aLEmgGDa
         mM+o/UEmnUKmzwudFepY1UsK7SGD8GViWGsaQePzAnnsehi5Or0CrTic9yHZomBDboFQ
         VWUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551413; x=1797156213;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8DmuZAQQA2xjhZUzUXRmc8r4EU3pwnb2oerE5z9bxDA=;
        b=Vdc/yAGzhClQkZiMIZrg8fjAIE2bjp4ezMnG0m4HK7ObB32VkdVeNrtuB+J3W1Oog5
         q+VmiDzgZFYt6Vv+ziRmMUYHba/PdU5DIXGBy2EaLjGtYYWALY4L4SZSaDPCTy9e+B9g
         r73VVb4ZhCBXWj9N5r1qCfBu6nfSGzY0GS34RE1ziI+sBkg33rg+/djzRkBHKW0Xy69o
         cjf+LqE/Lqd1PEXLPL+K3EbQLqtY79uFe4cDBRRiof62+RWRBRguC5ldBqbVcW5IbxKA
         w9pN00BeY/5zHX5JpeAqqi4TH8kiW9SQa5VLqKRLy/s7F4166X3jMFWXskI+m6tlKyvQ
         VgeQ==
X-Forwarded-Encrypted: i=1; AL+hErH1zVSFkWeyA1S7cyMFLSwMIXAWfYHsghCyYcMwfEwKJanh6KXawxngWvl1igMe8dflX0FLRLXp2QE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFVtAcv56j4nfph7uiBQVVpfg3rsHsRpWe53BbaVDaq5FkG7/C
	irdDmhCF/DRGyrqXtmBV0QEV+8pI1o1K4rj/fUYzmN05ZSFRq8ngqPGP
X-Gm-Gg: AZFdTZey2v0mkr1Djf8cOti5r2DcJ30vsIcehn6fZbcArlP+xk4kGMgTJT9hjOIvSAt
	YqwL2VQoD9bC1vEIV5mA1v76tYSgegt+fo4ctB0Qbx23xmBmgWSjxZR+NgqdSsfqKy2ZrJwrixZ
	gwcoC6dk0OfakBcXkR3wafZkUV0WWvaqYnwXL31y249FRSf3LUGEORdpvzwCWc89DruJfTuwjY0
	re0741y/lVSf6fzmGIknhnNQrGIxNG+kGqcwrnDudgiPVJDl6BpU9kyf7sX1qloGBuDxByZcpap
	Fx6+L6NcH9hO1IpwiDAh9LCj7VnAMiqe+NoZs3phrQ7hYar/d2aTZuAQCZ4CUP+9VGk2psvNaNv
	i2Ei3LuoLiXt6/RUI/EObWik1AvHVVoujjCWK/kXNHQLbDB8592xQGY2z3tTxg1rlryU/lY1FBk
	jBWjfaHu23MVjHEhVuNOCsww73dGjeVvlen1wGtiMzw/alJWEipZGpSycRuE+s7b81r2UQjL29S
	OpZ8Lnnn21zNvFZysFOZnP50rqz1WPHvok6vc8leEmysBgIk/1zmIBR6UbEaCNignSbJzmP6stf
	j4X6wsCC5UYQQEhjtGu8r2ZN2SpyCAb57PQMUjxweuRbXEq0aT/L6QXX/3gRtWls5YwthR2fu6D
	AxdlS6dx2zJf9A/lH9LEeabFG0NgAB9SObl9489E=
X-Received: by 2002:a05:6512:2204:b0:5bf:b6e9:7d58 with SMTP id 2adb3069b0e04-5c3861e93a9mr1784484e87.46.1796551412280;
        Sun, 06 Dec 2026 02:03:32 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:31 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	crofts@kernel.org
Subject: [PATCH v4 0/7] iio: debugfs register access through regmap in the core
Date: Sun,  6 Dec 2026 12:03:19 +0200
Message-ID: <20261206100326.45569-1-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More than 25 IIO drivers implement .debugfs_reg_access() with only a
regmap_read() or regmap_write() on the regmap of the parent device.
Patch 2 adds a core helper for that, patches 3 to 6 use it in four
drivers and patch 7 adds register access to dps310 with it. The other
drivers can follow in batches. Callbacks that take a lock or claim
direct mode around the access are left alone.

Patch 1 moves the kernel-doc of iio_get_debugfs_dentry() to the C file,
as asked on v3.

Patch 7 is tested on a DPS310 on a BeagleBone Black. I don't have the
other parts, so adxl313, adxl372, bma220 and ina226 were run on
i2c-stub under QEMU: direct_reg_access gives the same results before
and after.

Based on iio testing, which has Andy's split of the debugfs code [1].

v4:
- new patch 1: kernel-doc of iio_get_debugfs_dentry() moves to
  industrialio-debugfs.c (Andy, Jonathan)
- 2: no change to that kernel-doc any more
- 2: regmap lookup split from the declaration (Andy)

v3: https://lore.kernel.org/linux-iio/20261204181105.150419-1-zoone.rupert@gmail.com/
- rename to iio_access_debugfs_regmap_reg() (Andy)
- 1: kernel-doc of iio_get_debugfs_dentry() moves inside the #if (Andy)
- Reviewed-by from Andy on 2 to 6

v2: https://lore.kernel.org/linux-iio/20261128184025.87548-1-zoone.rupert@gmail.com/
- 1: the helper moves to industrialio-debugfs.c and is NULL without
  CONFIG_DEBUG_FS (Andy)
- Reviewed-by from Nuno on all, Tested-by from Petre on 4

v1: https://lore.kernel.org/linux-iio/20261124065016.185124-1-zoone.rupert@gmail.com/

[1] https://lore.kernel.org/linux-iio/20261127113635.1691512-1-andriy.shevchenko@linux.intel.com/

Cc: crofts@kernel.org

Rupesh Majhi (7):
  iio: core: move iio_get_debugfs_dentry() kernel-doc to the C file
  iio: core: add iio_access_debugfs_regmap_reg()
  iio: accel: adxl313: use iio_access_debugfs_regmap_reg()
  iio: accel: adxl372: use iio_access_debugfs_regmap_reg()
  iio: accel: bma220: use iio_access_debugfs_regmap_reg()
  iio: adc: ina2xx-adc: use iio_access_debugfs_regmap_reg()
  iio: pressure: dps310: add debugfs register access

 Documentation/driver-api/iio/core.rst |  2 ++
 drivers/iio/accel/adxl313_core.c      | 12 +---------
 drivers/iio/accel/adxl372.c           | 15 +-----------
 drivers/iio/accel/bma220_core.c       | 12 +---------
 drivers/iio/adc/ina2xx-adc.c          | 15 ++----------
 drivers/iio/industrialio-debugfs.c    | 34 +++++++++++++++++++++++++++
 drivers/iio/pressure/dps310.c         |  1 +
 include/linux/iio/iio.h               |  8 +++----
 8 files changed, 46 insertions(+), 53 deletions(-)


base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.43.0

