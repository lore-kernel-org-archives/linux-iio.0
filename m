Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795954700;
	b=FPhAnGCopiJbx9LhVM8qOLyRVMug74DN5ADlRaCcnIgvgZoSUxaUe61zXfnXJpdXnMQ8
	 bqO4rHnZxq+EOtz5jJQiHqt5b+gyaFntetPt1rYqe2XP2xCkxai7hWBcDJL/RhUsmJIuT
	 QfQwy++NPYRawp7FH2lVw/cc/MJtgw/6YlKmPcCIQM5EOodWjjfQ/mmcmiEaqRuho0VQ1
	 iobR+AkySlU4/jXhuj+kPiBppEYGEo74fOK6hiXn46dVWgTV9OkwKL9bzOYxP8sTPtDJ7
	 4aUVl1FTkoGPaOeWTGR3Yq1ABwDW98ysJNRrGaaPAiRmzUNUcoqr8YA9qfpRmNlzurw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795954700;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PerYolxLRWDtvtQXAWMlvZWP1CBFO+ua24cIUOSL27k=;
	b=NGl+s34+0T8diO/ZvcRj/HsOSJRG6d4pBbuuzsOWtHLam7qGqWeJcHWSeWfwXLDhNDTq
	 EIUBRlf+heW+VRg7Pof+n8vdNhGA/JciJ27Pz3GluCT6uGKh4+cz3+74vzzu7tTwJC0lK
	 tBbD3hw5/7O8FrGyMDm19v+kX4S0NBn11yNAYDQUSQz/y1Mu6w43fxXOGNGuYMjUP6+GD
	 hNCTgHU5ztUAuqeVd5DusxTps667BTLkmp4BYK1oIc+VHnDBW0Svglr2G8tspPZYMylLr
	 L72+sYkbWBEQlD1fpyAdPQyvXccWRmKjuCZh3HlERowwdmgs1PoGhGEFI98+BTe6bLA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="O/Fx58K9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0C4C606A327;
	Sun, 29 Nov 2026 12:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O/Fx58K9
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1795954699;
	b=x52I2j63l+PbcjzvOEYfDDfJh/xGvAPGsioAiIPI8PBiOcbjfHMIaw7GB+OK8+Rgnz8a
	 fcqAOS/7j/B+E+nvNiKkP8m5dAIm7MUcZ4Oh2E0uPnUcihM14eyccOIymVBdbCxQARi5F
	 2efKQJ2VuzOhi8n3PlQXEyd6MrDZxAyy+YW8Wz/2egGHlDMWa6RIJyMjbnp+7ZQ4awUmI
	 RJSKnte9ePwkKYbRJccXOyg1sN7EwsluDx/krEjgR78EaEnNfpuiyfXQ3ED1THufETOx7
	 W/z2nPjrjH5zyC0RMZQ3hO6Mt+et3Tfyp7IQY66dyKr5bQG/32uvZKnQqZupXJ6fjYg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1795954699;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PerYolxLRWDtvtQXAWMlvZWP1CBFO+ua24cIUOSL27k=;
	b=vMcdKCXgu6odYyQl8oizKizDOFQi3/QnF/7Ipw4A3K9xr+0Ka4g6UqwvKyFAf48nNHZh
	 Uhepyj5Z6DHBEwyvMX1AC52gnLjb+HG9xWLSM3wiP8ZP6dUs20ItOfIzdXjHwf0gjlueI
	 Y4u1UXJJpXC1+rGtBiPF+bBQVqyZkP8+SYlbBjMPvBE02EGTfI1nH5YlmK0+ahcmJCWGF
	 osaE1E3j7Zkrm3EC2nKMJsqjJTPAZ3jVCz+PIk/VAA+fBpOV0nhcsaTpCdrZP/aCnrt67
	 RBvRlqbwTRrPXiJe8BJJgAa9SWnTWN88iyaILYwRvPnBDUXk/zMQW9YIxAoV4WZQmFA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 66AAE1F00896;
	Sun, 29 Nov 2026 12:18:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795954699;
	bh=PerYolxLRWDtvtQXAWMlvZWP1CBFO+ua24cIUOSL27k=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=O/Fx58K9/Bzld80Y3OuPOs9gLXGNj1jWUy7R95rrANnt+E+w9k3kE6plHuWrcyzsI
	 g7Kk1l3dzNcsZIN/ML8TwJ/RY5qArXAbscJENKn2CTr1yJMGn2Zh0VR8Vb07svsIW8
	 zlaJGUa7MkhIXgFMrEb2bmC/CfbGPKky90NDkAwS0eVaZpGzFgTrQGuoG0QlhHlBtl
	 tK0+0Bn4vrVwwjq41PgeLAcqndi2B6JPCzA6JC2C7unq85POiHG8kKfHghhMt8SaAD
	 AM4N55c5OiTUfV/XNZNKufOLWrwT1mufyhPYoh5D9S8jOzLVJ9rTSojMyWZtSrUUOv
	 RlGZC9/ijcMhw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BB29D4E464;
	Sun, 29 Nov 2026 12:18:07 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Subject: [PATCH v3 0/3] regmap: handle values wider than val_bits
 consistently
Date: Sun, 29 Nov 2026 12:18:04 +0000
Message-Id: <20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNyw6CMBBFf4V07ZhOKw9d+R/GBS0FRnmlhUZD+
 HcLbtgYlyc599yZOWPJOHaJZmaNJ0d9F0AeIqbrvKsMUBGYCS4SREzBmqrNB3hOHY3g8wYUjQ6
 SUyoljw3PpGJhO1hT0mvr3u5fdpN6GD2usdWoyY29fW/HHlfv34dHQMhRF1zwRApMr8Gi5qj7l
 q0fXuwqIv5VEcAhw0JJlZ51Ict9ZVmWD52JzLgSAQAA
X-Change-ID: 20261117-regmap-kunit-val-bits-6473305e083b
To: Mark Brown <broonie@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, Danilo Krummrich <dakr@kernel.org>, 
 Johan Hovold <johan@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>, 
 Jonathan Cameron <jic23@kernel.org>, linux-iio@vger.kernel.org, 
 linux-kernel@vger.kernel.org, driver-core@lists.linux.dev, 
 linux-sound@vger.kernel.org, Neo Chang <YLCHANG2@nuvoton.com>, 
 Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795954687; l=2244;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=iS5W7JQLz7PoK35jA9K5CT+uIszL0hLOYZotng36fAE=;
 b=IzHI5zJIUEPCfUeNgqud6tm5A0fpiSKNCDwgzLiGSvkBiuEesgtKx+Hesn24PUPiJvpAY5bpq
 Rv0gHn7nEhzCWH9cL6w+3VkFBn2BsZKbwq+WyyFaIS3Zy6maFY0iW6+
X-Developer-Key: i=raffaele.tranfaglia@gmail.com; a=ed25519;
 pk=mweuSGNM6vguCTdqa+aiHwMXdgk70suj2wolzCp6XGM=
X-Endpoint-Received: by B4 Relay for raffaele.tranfaglia@gmail.com/20261011
 with auth_id=1160
X-Original-From: Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>
Reply-To: raffaele.tranfaglia@gmail.com

regmap_write() takes an unsigned int, and what happens to the bits above
val_bits currently depends on the bus and on the cache type. As agreed
on the RFC, mask them in the core, before the cache is updated.

Patch 1 prepares nau8360, which sets val_bits = 16 but writes 32-bit
values to its DSP registers, so it would break with the masking.
Patch 2 adds the masking.
Patch 3 adds the KUnit tests from the RFC, which now pass.

I searched for other drivers whose reg_write() handles more bits than
val_bits and found no other clear case, but the search cannot be
exhaustive. Implementations of reg_update_bits() do not go through
_regmap_write() and are not changed.

The regmap KUnit tests pass on arm64 QEMU. The nau8360 change is only
compile tested.

I prepared these patches with the help of an AI coding assistant, and
reviewed and tested them myself.

---
Changes in v3:
- Simplify the val_mask computation, no regmap uses val_bits above 32
  (Andy).
- Rebased on the current regmap for-7.5.
- Collect Reviewed-by for patch 3 (Andy).
- Link to v2: https://patch.msgid.link/20261125-regmap-kunit-val-bits-v2-0-81db3b79cd3f@gmail.com

Changes in v2:
- No longer an RFC.
- New patch masking the values in the regmap core (Andy, Mark).
- New patch preparing nau8360.
- Use be16_to_cpup()/le16_to_cpup() instead of casts in the tests (Andy,
  Mark).
- Rebased on regmap for-7.5.
- Link to v1: https://patch.msgid.link/20261117-regmap-kunit-val-bits-v1-1-a1cd02063217@gmail.com

---
Raffaele Tranfaglia (3):
      ASoC: codecs: nau8360: set val_bits to the widest register size
      regmap: mask values to val_bits on write
      regmap: kunit: add tests for values wider than val_bits

 drivers/base/regmap/internal.h     |  1 +
 drivers/base/regmap/regmap-kunit.c | 60 ++++++++++++++++++++++++++++++++++++++
 drivers/base/regmap/regmap.c       | 13 ++++++++-
 sound/soc/codecs/nau8360.c         |  3 +-
 sound/soc/codecs/nau8360.h         |  3 +-
 5 files changed, 76 insertions(+), 4 deletions(-)
---
base-commit: b65165787330d13228a0d89e211971f65607ca92
change-id: 20261117-regmap-kunit-val-bits-6473305e083b

Best regards,
--  
Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>


