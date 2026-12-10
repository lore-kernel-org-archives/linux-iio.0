Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796888246;
	b=JGn8/TLB1+v42h6b0NKPmcXW4Eiuk0c6Ad5YKFA8qqMK8JrbUgGNnAIvSAVfOImcPCzJ
	 WF6hqTVnzkcn83sKXJgXjzdjHJ93OX5D9iAT0ToSLWgLK2M0jsTNTga3JlfnR0nrlj5te
	 UxOClVXuKFGbEx4LyTzALh+NBs6LeespvltVvf1ZtyCtLi5wiNfDVZ5xabuSX4wfkidgj
	 TY7T+qa9jQVSPpZgRlFbca0MAMCqMcMpPA/tYINGK8MZ1sOLGQtcFhdXA/Of85vbRmET6
	 mK3IFjGXfRq4ppFqYUUxiEbxO1VwDd07uMEkoz6xVZWxY3hYZG58WtSjuOwpF873IsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888246;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=FsseDvLpqR2VK4C1DpNsgi6/MavOcbCkW0CW08MR5MA=;
	b=GoquCu7x9sdAOyZrjZSBBKrtMdlJApaqieFndWtXMXbCQBaWe0IYVSiCPvZpwVznMpe8
	 GSAbrPp2fbDRDgKLmI8IPzk9bmqlEEgEw6YvtuplEKlHCPd8GHNg6GTiU0JcXm0BRq+Wu
	 9BHQ5skzv9N+uQXK94ayvoOZYeZdUrqyt6GoGcP4iseXwW1QwZFjzjdTw5atIgJXjyfBN
	 OkCnNPzl6/xYJqc2imyiHZAfJE3DYJzjsApKMuhYHXr07Yxn2FGk2rBXYW76FUroduIbr
	 zDD1Hxs59tB0vbAlYqoBLK/oNeUxRGC5PcC7PuTD62UkeFCxN+bdMOjvj9IYUKlTnUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJM6VXCs;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28848606A685
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 07:37:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28848606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iJM6VXCs
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f05bc71e01so11090495ad.0
        for <linux-iio@vger.kernel.org>; Wed, 09 Dec 2026 23:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796888245; x=1797493045; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FsseDvLpqR2VK4C1DpNsgi6/MavOcbCkW0CW08MR5MA=;
        b=iJM6VXCsEpmM+8mNEPATlWlRQuL8wpomACnCLgwS1nsjsYVvN5ayY7m0OrnFYE3ds9
         oCA+ZSgvC44bO68H2UNSa2hQeDWAfuMWp7e7b+hrHhrLYYbzflxkPFuikbVbXxUEQJXD
         BD0+VKWXjqLJzkMahLq4xdxQICDJoOfVFEKfGoKmN2BA3pNwLFPJLsY89vpYdolsCg1Z
         cqdPO14E63YYRlowpQrz6Jpg0gHu7Wy37QfLIh4OaJFuWQZwrh3Flu351ep/kpJWlHGx
         o28rnH6Eh93iEqTECME6yQUtIe9sQiAWdhLcWJxfSvRWc7w6JgH+1XSZcqeqfI2JlsFX
         o+9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888245; x=1797493045;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FsseDvLpqR2VK4C1DpNsgi6/MavOcbCkW0CW08MR5MA=;
        b=AYKTmVeVJxOPd2bO3zPsapNF+gWYcDw46QWI1Or0QZmIXhf3KgJqHsrh8Jjugk+i3o
         WAbCXcwNRqYjEtmtu7AoBB9HTB41pjmbi5/YqdWgN8P9ILcp/aVoK5QRNnhZp/ND3TOT
         SUPEldziYBcv6hjIvSa/a0Eu28z/6nyUIMdpQDkj7a7IEtjhiGyU/7kkoeIp5bE3O5p9
         wjJ+YYxC7ue9FPxi1zx0NkGOF/4guODnMm/x2SFOjEU3/6ierluotRO0erqWPT8Q4Q7y
         pCv/2KPgez9MjD0R+hCg5jaDlRlyVzmNWlRqFkg4x+EwFYy8dQSpF2f5xIVl5YuLzco5
         9g7g==
X-Gm-Message-State: AB4q+uHptTibl2pQEPXW3x4XEEECMKsnYNvD11ASrEbw5ygcJgU6O7+l
	4G3zyp2YeKgwAEXOuD1gAPbjRZY+gwW97Y5mFPijbGAzYxe6jcTmbkG0bTCBWHvEnOE=
X-Gm-Gg: AZFdTZffihyDxtkBntGsabGdDQX4KMG3potFsCSC+42zgokNfOieP7AexMBCT6LL8cU
	+UMO8Vgm9A7ryXwiIS27TMWEuaZ9Wz3m51FxxGygioOn5jYsf1G9zCfp8KOiw5baA3+hMFwcbOS
	Mt9/kwGEexEcckcycCyzHZ70rBOwJXuuOcaM3M1Mbtl3CHzHSwBB2/mGLeRGVqd84OvmfZT3bYr
	EwFs7JaK5r3+dAuP6Og+0Ocwm9t8q8h9gCdoWCgvsPoGoHk6J2BHOcecixe+FYmiacNkKlFWI4b
	AsoXypa1azErfutGF/+RC/gJgisY19NSznm1yhTjX82TFjNJNMfvQ4rZ3ttW3FDTiBDAghiJiU/
	RiPnmdK27Awdsq80f7Wmhrc6ornRr1fKzcd+xX2Xfbd0VnKtehuwGVU9ylgFL67ZOjX0WX2fEAJ
	LNsym7RsAkiMg/7Grsh1x8irsE4dp8DDFNW7AT8VlABkzapfX/6lprbCX/3whc1XtMmNPTl7x8U
	rPzBr3/7N5DU50XTCMxzkCV5j8+p8j9tgPoO02zPWXCxod9hKRg/2rqpvP09aTacFZE9i2I1jft
	NDh9ncXrOQtnJuxMx6y02PTfofzAIcuINmFn/VWkI/OhGKM5L6K5pEyEtVpOYYDRuC3hZFg8zhX
	PwZ0n5rI3YNnOhPVTpEhKalsd7fk1ShQ=
X-Received: by 2002:a17:903:38c4:b0:2e9:5714:608b with SMTP id d9443c01a7336-2f42c587a55mr56294475ad.34.1796888245427;
        Wed, 09 Dec 2026 23:37:25 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331a4dsm33747405ad.6.2026.12.09.23.37.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 23:37:24 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Subject: [PATCH v2 0/4] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Date: Thu, 10 Dec 2026 07:37:12 +0000
Message-Id: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBA0auQWTtJO5YGvYpx0ZZRxmglHTEkh
 LtbYfkW/y+gXIQVzs0Chb+i8s4VdGggDSHfGaWvBjLkLVmD0eErzK3rLKYnhzyNimyid3Q8ecs
 BajkWvsm8XS/X3TrFB6fPfwXr+gOStQZLdwAAAA==
X-Change-ID: 20261210-b4-max5481-cleanups-e0b6423961ea
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

This series fixes a DMA buffer race, guards against a NULL spi_device_id
lookup when instantiated via firmware nodes, and cleans up header includes
in the MAX5481 driver.
 
Changes were found with code inspection and compile-tested with W=1 on
x86_64 (no physical hardware available for runtime testing).

---
Changes in v2:
- Add Fixes tag and drop inaccurate module removal mention in patch 1 commit message (Andy, Siratul).
- Add blank line after data->spi assignment in max5481_probe() (Siratul).
- Split header sorting/grouping and unused <linux/iio/sysfs.h> removal into separate patches (Andy, Siratul).
- Store struct max5481_cfg pointers in max5481_id_table driver_data so spi_get_device_match_data() works for index 0 and non-OF matches (Jonathan, Siratul).
- Store the chip name in struct max5481_cfg instead of falling back to dev_name() (Andy, Jonathan).
- Return -ENODATA instead of -EINVAL when spi_get_device_match_data() returns NULL (Andy).
- Drop the devm_add_action_or_reset() conversion so failed probe registration does not write to non-volatile memory (Andy, Maxwell).
- Link to v1: https://lore.kernel.org/all/20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com/

To: Jonathan Cameron <jic23@kernel.org>
To: David Lechner <dlechner@baylibre.com>
To: Nuno Sá <nuno.sa@analog.com>
To: Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org
Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

---
Oscar Alejandro Sánchez Lucero (4):
      iio: potentiometer: max5481: Protect DMA buffer with a mutex
      iio: potentiometer: max5481: Sort and group header includes
      iio: potentiometer: max5481: Drop unused linux/iio/sysfs.h include
      iio: potentiometer: max5481: Use spi_get_device_match_data()

 drivers/iio/potentiometer/max5481.c | 38 +++++++++++++++++++++++--------------
 1 file changed, 24 insertions(+), 14 deletions(-)
---
base-commit: b83b037f934ea2bca81cc159e11e6814bb435ac7
change-id: 20261210-b4-max5481-cleanups-e0b6423961ea

Best regards,
--  
Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>

