Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724439;
	b=4TM8t+2EyxM+XpERAqWEW5Z9DErUnLTs0zdCa3RkkP9Mod+e3Wf7nVtjwjaAYmqQieCb
	 vk+lyyjMbXjEAX+AneXEM8aV7030of23oHEjpVMFzquOR1GHUYd+MSrjsNwoSTQdil5e8
	 42OJRY2xHzAaQKwcZgToP70pf+wEuME3YdnhJRWXuk5QwpQnfOBumQnLNmxbYK1QcNPo8
	 LZH1D6KQEeSDGvKbKQgr02gKjyowiSZXIbnWnoToqT1+QmM23pnH4h0aWriFd2aHhCL+O
	 GhjOhjkJk8xWbG9ndda7I8uqUpTdh150Au4tEqh18jsN3dV9K6ncPoNNdImCtsQmllg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724439;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=7Ev3Jn06koLM0AeGYTw6k6DGk6HPeAonQWi/oENJHvw=;
	b=wvV+USqiAb5sT/xr8eeXrjRev5+RW11zhyy3zVaZdxgpjXOlwfkPK5uVqwe7WX6SQju/
	 g5MmZvl5VAzbGPD+E4t17/DdeKhk1u+hRegxQw8khjXVvepKladpniZU5Cieq/4ZhBFw9
	 ZPEXHFC55Y4CwsEjSvqBzLHh0avwUMIbrcER031kt0RLWSm5LNqvu6I7T4WKioyi4XWK1
	 FOSIy6qmAWbpFTiTrGypvxr+6mmPBGgoG6k/z+bDq9UQUc9JubI8IDEok2ELpGVDT3GAs
	 b/ChP/MT3mON8Ae1omdfWuZpdt573A5EddcqZj0Rq+v+LDayMg8kdiraxCUwBAdN+gA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=an1HwkKZ;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=DD0N323V;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EA72606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 10:07:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EA72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=an1HwkKZ;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=DD0N323V
DKIM-Signature: a=rsa-sha256; b=an1HwkKZBqdAUCX3lgVbdKkTubns1tsg1GJv3eXF5F+O7XnjKrzaaaCmKiQfgDdeDP1+QkRz2zaRjyOhyEIFJh9WhtrmAgtadQ9LO3Q1eZks9s8tXme7DAesE1Wayum6NleaH8cXvupzr9uNRoFMOXtAD2cqUGXoSWxqQ4FZA8EHrFRHzEPqP5PLHSNbWrk5YguQVZSXZ8YBC4dO0gY3UuCXTuMD4dZzX3ESkxST7XQfZsAJP+BqxgaYQ5FYcWLtn1G/v4CRF/vbiIiQZX3dHmFqiwVe6jMhDga1knEnmCAmPFbii5oFHuxrf50Kso8Z7nsMQQSDgS4JIJT6Evqgmg==; s=purelymail1; d=jakkapong.dev; v=1; bh=NSKa3rKB3N2z9CsmHxnXk3AdYjpbOPIJA1CPpblswyU=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=DD0N323VqyOqyl0I/nw3Soroa32Si7PNZTRqeVAtIfCndOsAP3SyYikuV1spGTIbdtza0PK6ZKDOhZO/yH7h7s5AutHMgNjx04OLXeKkMye/r2AEcGnYxrFbXCQtyswnTgmOG6PvyjDQRdkNIeoLmP/yoGHuj3RiUeKHhBgyq8Aj7oIMQRTUiSrCBPa2O3M4YsFGjPt8qlpmxjcwCtX6WNcikTgXy8Mnu4hqWih2GfLwZrN626KnQT3J9VVYhvjYxt1vgdW4KKexU8XTxqX3CnmGSYvxsOpWkwmysPHj6ufYudjrG5/y/nkRcHC8BK3W79roweE44T05dr/lyZzSFQ==; s=purelymail1; d=purelymail.com; v=1; bh=NSKa3rKB3N2z9CsmHxnXk3AdYjpbOPIJA1CPpblswyU=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1978296353;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 10:07:13 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	josua@solid-run.com,
	architanant5@gmail.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH 0/2] iio: adc: ti-ads1015: Add TLA2021 support
Date: Tue,  8 Dec 2026 17:06:55 +0700
Message-ID: <20261208100657.76724-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

ti,tla2021 is in the ti,ads1015 binding and used by cn9132-clearfog.dts,
but the driver does not know it, so the ADC is never probed.

The TLA2021 has a single channel and a fixed full-scale range. Patch 1
makes the driver use the chip's channel count and patch 2 adds the chip.

Build-tested only; not tested on hardware.

Archit Anant's ti-ads1015 cleanup series (v6) overlaps in one place, the
"ti,gain" check in patch 2. The conflict is trivial and I can rebase if
that series goes in first.

Jakkapong Saksrisuwan (2):
  iio: adc: ti-ads1015: Use the chip's channel count
  iio: adc: ti-ads1015: Add support for TLA2021

 drivers/iio/adc/ti-ads1015.c | 37 ++++++++++++++++++++++++++++++++----
 1 file changed, 33 insertions(+), 4 deletions(-)


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

