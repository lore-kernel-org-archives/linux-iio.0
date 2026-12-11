Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969253;
	b=YSxTwDGhZY98mbq6S3OKRD7txpk6kPzC/giEy9KaUW3I12gAAno59NcvUJ9mUx+Jq2KH
	 HvxHq88FMiFmykyQRf+/mVUJ0ftqno3wOM3hwGzBnonwNvShIjU27oZmOnWp0tKzKPlyB
	 Z+bYLA4C6FNkCM4eyYUPMKQHhDEv661rhyWjEt6O/oLQrKnxry+G3V1KdOauCMr1yh+ZG
	 YgjqZq/pGzMJcwRhB6C5tAhUGzymjepc895CUNlQL0d4P9i1p0D3QqCDb0+pEP5sUoAcu
	 ILD8opNYKZ044sQU4jKZb5KJlANAEYoXG5x0CWpuE5z9sXZLb8Ynr/QngjBe4Zzp84Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qbRrln2qOO5afeY+PIgGIyhDFe+rSIVWkwa4TP+ZnF8=;
	b=sb3hMgv9eqNsz2g3BzV1N0IVonpK+Hc4xcU0MGn0L6vtk/xjdhBl1SCKegbAenktWHJU
	 GGW6b/RDs0XlXWfUiB0+n3hYCsXX26lL8o16OC/WcmsaaPB29bNYhpZFzJdLY9JJ2V7y9
	 Asv0d+IAprxDlA0dat2uiYh2FZJN/2hLybMytwjeXmvr0PkIp/Cj019R3H55rYNDDMeLV
	 3KgD5jFjfC3jkAHVT1znlwDqIye3+ZukrxKWRFufaxnTa909vQ+pDVHw/MK/JayC5HHsC
	 S34J3Il2bHPJLlDhCpKNXU1ZRhtKLssuW0d2T2SnKDCpYBSxQV4Zxyt1rlJDKdsblDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrFS74ef;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14D0B606A31D
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:07:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14D0B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TrFS74ef
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f052ae3c86so2828675ad.1
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:07:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969252; x=1797574052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qbRrln2qOO5afeY+PIgGIyhDFe+rSIVWkwa4TP+ZnF8=;
        b=TrFS74effJOimN3AR7hDInaspLOzZ8RH303Ia1WqyLCRNGyOg9uTIcn4RIMt75C0r6
         tuJSNLrNewVriQQ/B7Q+HkHRLTZSs5KbI0u+58VrNLQspD7EEnqkYDSvaOczEB9Dy1Sq
         RuIhchfR3/KMW0rTABB1p0U+KAt1fU91Un2zSyHkOVwEZkb2mXXazbB52e2FUQHFBQOw
         QChAm/F8rB4SVwzHuQTudD3n90yMHJKb+cJZViZbPF2raauqANXUzAw7jKFEIYSZLofO
         virnYZx6N0lJTNovILjXjbwJc2Zg9/GFz7h6I21lXMFnUfI1xWBwCiWmhFHU2WeTOzPy
         snoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969252; x=1797574052;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qbRrln2qOO5afeY+PIgGIyhDFe+rSIVWkwa4TP+ZnF8=;
        b=WTJIc3OUR745IW+2iXIJkNMnbDNm5Yi2yaKNHF1ujze4bxxgUzTFWXOK+1XtrQcRhJ
         PkwJ24sd26M2ZV6eS5od1G4U85grOGg79wMwmbGq4ullgxB2aOFDSFq1ydgeNQzOrlCc
         c3sluJkuWhtbO4Y9C/4micoBl4O6NPcwHZhZUmWNP2zwiNbzzZ0VcRDhwWBDnEN1DALO
         Hm9KKBLCy+XKa2lwEMGffjk0IRTwEK7UEjv/oglhsV1LV8t8CGHXo26CrVFfefcdVAj8
         MszuhOQNiFclE4V+gTKn1THl6z1t6LcjLauk9Cb/wFb7I57TOtec+bVfPWTRQmoqmE7R
         ydoA==
X-Forwarded-Encrypted: i=1; AL+hErHGVSSr5R6QuyqyCEjYgsfsQJbpraJcblB6wOS1cjkHY1EhjO7XGRIa/2uvEU44NxJ2cFyS8vajkZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFzcvf2+oj/89tts6idfcHiYZ/Ht4XDKhdziIZ9UvrxkycSR+vO
	SekkNVGSgoDXqLXYZh80ObUGEdfpxpCbPXUyfSB7/lGwhZ8/qKeB8XqQ
X-Gm-Gg: AZFdTZexwv4rK7LLUUHOWB0fN1eQa0Q2B7IZ1sFQe3dYprG+/vDCZgi7616wuCMqM1z
	lxrK71kXTS7vQIsP+kK7T9MAzWOrcDrlV3o7BxHB+lfya1qckoJcizqNyB1OBxFyNi+tGS7aZe8
	zrYp2TfTgnNGDLRAt1qI43zrkI3zwTF3VhxjOU8JNcEOKQKa8d3VPf2esWYkDncFSyygbfoM6Tb
	2DPYcoGIqsiBH2hSxA9q8DG6iMdnDLiAfMbcjymhYJc9F4CgHs9bb+Mp1zZsdB0+sln32Y+Nu3l
	s90wKyadPuDexgpiHsUOKULqGUTKTO61EBLb2lFlubVFzby8nPpPfM+8H7W2EbDXeHTbv1TBMgG
	GCVvylvnhODgDzt0JjDAHxubsl7ixmpSaE0SZg/MYxW5JSSuNsIeREmjnraybD3MZ3R1FGdvlih
	/b7MNikEYiuyzciGtXWTwXGd5kIYbPe8rSW/QsXg/RDoYYSOuKrERWl9Ssk3fPG1YxneYPCHxLH
	LNGS8vJpXpcoXmFq7/bU9L2CyKlSs04J3PagbSO3BzmAnePfJVgBislgc5wmzOLLxvmtCqh3LkH
	bBFqLDc/DzgDLskLePuM6XtLfAW+IauPrsuzoPlryKxNMy5XXKWS/O/C6TbvW079ItqSTH+rVok
	Zkg==
X-Received: by 2002:a17:902:7890:b0:2f3:fee2:53dc with SMTP id d9443c01a7336-2f47b7e94famr11243425ad.13.1796969252232;
        Thu, 10 Dec 2026 22:07:32 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:31 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 00/11] iio: adc: ti-ads1015: modernize resource management and driver setup.
Date: Fri, 11 Dec 2026 11:37:04 +0530
Message-Id: <20261211060715.22557-1-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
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

This series modernizes the ti-ads1015 driver by updating its runtime PM
handling, error handling, resource management, and register bitfield
operations.

This series builds on top of Stepan Ionichev's devm error path fix [1] and:

- Replaces SET_RUNTIME_PM_OPS() with DEFINE_RUNTIME_DEV_PM_OPS().
- Sorts the driver headers alphabetically.
- Returns -ENODATA when match data is missing.
- Uses a local device pointer in probe.
- Converts suitable error paths to dev_err_probe().
- Drops unnecessary '< 0' error checks for functions returning 0 or an
error.
- Converts mutex initialization to devm_mutex_init().
- Transitions runtime PM setup to devm_pm_runtime_set_active_enabled().
- Removes the unnecessary ads1015_set_power_state() helper and uses
runtime PM helpers directly at the call sites.
- Inlines the redundant ads1015_set_conv_mode() helper.
- Replaces custom shift macros with FIELD_PREP()/FIELD_GET().

[1] https://lore.kernel.org/all/20260529183708.17819-1-sozdayvek@gmail.com/

---

Changes in v7:
- Incorporated review feedback from v6 into the existing patches.

Changes in v6:
https://lore.kernel.org/linux-iio/20261109165139.30803-1-architanant5@gmail.com/

Archit Anant (11):
  iio: adc: ti-ads1015: use DEFINE_RUNTIME_DEV_PM_OPS()
  iio: adc: ti-ads1015: Sort headers alphabetically
  iio: adc: ti-ads1015: use local device pointer in probe
  iio: adc: ti-ads1015: return -ENODATA when match data is missing
  iio: adc: ti-ads1015: use dev_err_probe() for error handling
  iio: adc: ti-ads1015: Remove ads1015_set_power_state()
  iio: adc: ti-ads1015: drop unneeded < 0 error checks
  iio: adc: ti-ads1015: use devm_mutex_init()
  iio: adc: ti-ads1015: use managed runtime PM setup
  iio: adc: ti-ads1015: inline ads1015_set_conv_mode()
  iio: adc: ti-ads1015: Replace custom shift macros with FIELD_PREP/GET

 drivers/iio/adc/ti-ads1015.c | 229 ++++++++++++++++-------------------
 1 file changed, 107 insertions(+), 122 deletions(-)

-- 
2.39.5

