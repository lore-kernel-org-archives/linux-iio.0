Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798612076;
	b=sAkUtFqswRb0HW3uWgxYfrncQmK30Oq43rzvtjYIDDtSO+mHqjoEts6gbPsXQSWZO6vF
	 b6L8yAcMT+7GQ/zVwG4mfFUPdRP3REvnadnQOUn809euUszGwfJf4E8btAEX+NAU8ogUz
	 ysvV5FC6jVOFC/HedX1GPD/Gy7pEXRJgzSWeYEwgzdzrzNLaBfxAD0hIvj05PNXodfNwq
	 bSbhc55nXTx/c6TV6cfbpP2pvb6x8QJHGi6T9J6rJek8WrdI7UrBErhtdDaFzw22DH1l9
	 mo/DL6RXKzsyym9JDjpZjIbwiRnEcdlkPbBJ6hGu+nZqmAXyhKaqchEuymufyVY8xYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798612076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
	b=LaGRoku7Mfh8FpH62AB0MOAKfngdJko+Xk62gSBvcfjLFvsG7Z47DCXHLvsiz0u35NoK
	 m8pquTpJbtZdXPq8sPVILX6muydE/3K4O+XugPeWX2aXEDthV4SnYF6dY/NUMzgLfFB0M
	 205zzEuOUnp5pw5vZvOcBH6stwui/Z1EiVXhDBHf5f86Y3ayNzZlTRmjZFwZm3hzHiYMn
	 RD0ORsTZ4wJWu2ZBYoMw7SUYwu6wmnxurtBVflkeOnfxywUbL9Hp36v9DejkkwpHP7pH8
	 xLkJh3OdbxMoTEqzX24V+spB67ZQogXTWl5LCRdiyJQWmYOxA4FQOrlVSDALU0EVVYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsGUY5ZR;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5902F606A682
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 06:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5902F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VsGUY5ZR
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3bb81a06d39so3244650a91.2
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 22:27:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798612076; x=1799216876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
        b=VsGUY5ZRCQuW4atOg+oL8mdlizHX243YCN4jM3ONQFZym89z9pOxubQ5ygZqdYUZ25
         ERcZ7bljMemOUpkUcvPdSG7IQsORGQtDDNZVibYAhVaCeVTqqVE0SsKUa0Bm6CbxGHeL
         v3+XCrnIhq5xum6nt/SClC8UwbA2fBC2p+tINSxuL7QgEYAOktzVkGN1QPPLupkTQrRR
         6J614wQe/doz8b9+6Pbwjur9cAHXOWJ3yIJetIIcWAF3VWkWimCF5EZOLWjvyUmHTI/v
         PR4EbQrTAebJprVKgz4+WOM1ZyzIxZI/J9/SVjX0yLfbA8MMZRDfxUx/vHz5j9cMmsGw
         JKUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798612076; x=1799216876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BhmxQvXWTqdgYQUdnFMEBkvLpazWIakOsHUbvcOaYoI=;
        b=RgkexrMS2WBukKQ/nL3ot78EZdR0dMZOlx2BgTzhaIyOFnn9TU5fYwwnD0hoOHYnoO
         wIhujYTLJJW7Id7NLfgtlBGT8+D7HK8kt//IpCTdTztXaTH2+HmDK6yjeHLkm7VXaTSw
         HnVpQ3TjseFbNIELCyi9gDopZk21RwhwXBWKnjZPqn8MWlsEMK8/MhaeAfPEUybGs1ZS
         7Is70fhoZlA2AFK/3Rz4tcFhjyX9Vt/cN6N3pgINsZZbUwCLrDHRE3ASgmHxL7a4rR9I
         l1dF4w/FE71jbWeL4If/fIBw6OXM5akeal3R9TNIHuLf2gvlcRa3eC3ETeomuRjYUij2
         +yLg==
X-Forwarded-Encrypted: i=1; AL+hErGoX0+y2T9/kszXZsX45JM10yDYRXQ2kFQgF+hGkwfttqIV3uNoiJ6V2YdxMiVE6Uty8nsMGo4sHvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTfEVPGzPIhG/HVBD8qY6oClj27leAcmLqLUtZQApMlABtviM3
	Hjq9LQkFg6n9MZdXZXId73UsBu+7zKJZAjRVhJOQPcdduvrotaU6po9K
X-Gm-Gg: AZFdTZcL0A/GGeYdsnNre9ZnVuTiftUtvaKQgGc4DKKtZmfEqnfs1RlwqC69XuMpFXL
	BFe76e2k3S5Iu40A9qLUh3FE0tO8YTYp6arSO5MiBvECPc3kM4Vn66j7G+Txeo41JiUUmJd2fvu
	GK62laMYwIQbvunzpUclNJei1xqPNkWTa/UEO0vZTGARJgpghiSsYPnQ9Edl/MZSlzhBLa+PFcR
	aUqpIbcCvAXGDf7rwS94yyx8yY+jJEoNB6fHfggLBuHY/I36PV+2XlNmx2b8APrzyBlq5li1VM8
	aAPsFES0rT6/r4LID/oiF1A6GOcMyX9b8PXB9qrXauK1IL06Ntdx5WwLc22MhR5Yk7Ae1L5P8X+
	yxbMGYZx70o/JluW3Mw6f/liWjKioiXvBUMnQnoOPOH9+BWgQsTcG+d0iyvhjlfTeFjyOP/DMJF
	exvtxtus7QIDGrKXeHegHJm0wpD7DudQEAb98Q1q71ffzlxIBc00mCC0RXdg1pW66aLlg9Hazn0
	YgLQ9L0EXtTeHoKqDjx2yNXx5L9GmNumUyMi6GV4O+jjc9V+2Tr7+6xgHAflsLZWS8LB6UbiAhD
	fLdFq+p53FQzgYIGevRLjDBvfgcxFvQZGxI=
X-Received: by 2002:a17:90b:4ccb:b0:3bb:7763:d245 with SMTP id 98e67ed59e1d1-3bbbaed31b6mr19674391a91.5.1798612075556;
        Tue, 29 Dec 2026 22:27:55 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb815599a7sm49909511a91.5.2026.12.29.22.27.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:27:55 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 0/2] iio: trigger: serialize pollfunc attach/detach and fix loop configfs UAF
Date: Wed, 30 Dec 2026 14:27:47 +0800
Message-ID: <20261230062749.1388607-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

Following Jonathan Cameron's review of v3, expand this into a 2-patch
series:

1. Hoist trig->pool_lock to iio_trigger_attach_poll_func() and
   iio_trigger_detach_poll_func() so pool emptiness/weight checks,
   set_trigger_state() transitions, and IRQ pool updates are serialized
   across concurrent consumers sharing a trigger.
2. Fix the configfs removal use-after-free in iio-trig-loop, dropping
   the now-unneeded -EBUSY check on loop_trig->task and cleaning up
   iio_trig_loop_remove().

Changes in v4:
- Add patch 1/2 to close the pollfunc attach/detach race under
  trig->pool_lock in drivers/iio/industrialio-trigger.c (Jonathan).
- Drop `if (loop_trig->task) return -EBUSY;` in
  iio_loop_trigger_set_state() now that patch 1/2 serializes
  set_trigger_state() transitions (Jonathan).
- Move `struct iio_loop_info *trig_info` inside scoped_guard() in
  iio_trig_loop_remove() and drop the redundant NULL check on trig_info
  (Jonathan).

v3: https://lore.kernel.org/r/20261229095310.2922822-1-0xbeac@gmail.com
v2: https://lore.kernel.org/r/20261203193202.550807-1-0xbeac@gmail.com
v1: https://lore.kernel.org/r/20261202034718.2917551-1-0xbeac@gmail.com

Gemini was used to assist with code path verification, QEMU KASAN
reproduction, and drafting the patches; the final code and changelogs
were reviewed and edited by me.

Yuansheng Yang (2):
  iio: trigger: serialize pollfunc attach and detach with pool_lock
  iio: trigger: loop: fix use-after-free on configfs removal

 drivers/iio/industrialio-trigger.c  | 45 ++++++++++++++++++++---------
 drivers/iio/trigger/iio-trig-loop.c | 40 +++++++++++++++++++++----
 2 files changed, 65 insertions(+), 20 deletions(-)

base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
-- 
2.53.0
