Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796560091;
	b=1BETIG2IAP49mQs7X02j8OuuGi512NPlGNPxANZvFkAFB/M3GTGn2jDMuDWWrb/dotMO
	 +bUMOXhH2Qi9nKTjV+4bnMIGzK1mril3fcUjwbB3/95B53Gn9WTt8iGTAvWPIoV7oDqjJ
	 uvv+i+3qRv3G85xqpGq5mDcznrDnaA0hB75JtjCoOosnwKxGWyJlneCQM3EInLkAAMxEz
	 F9LFB9SNKREzEU2tvisrSTdO6+0Hps8icEaKLTX8uRRroHzqcVDB2Wkor1hMPP+UsIgNl
	 5pZHjEkjxd98OEhySdGTDwqGqM93upubhEHjzW41OS4SJx79NKfDkE6T4yNtPDKF7Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796560091;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PM9olZYwfftJXj/fd0kiWhk75y2zUcuvjLOofWY93to=;
	b=HF6guIc1ZspgwSJjAc6XFjVT6vSfmHLZM78FyjTdK3udFcEEk6LzClZmMMPMoG2Bnqce
	 ssLqGbwFcM7nj/n3bzpmXr87qmUiDEH4+TIzM5I7oz/PUoTT/658nRzzG7UNM4nXu0FaX
	 3yApyCkyr144gHcpzDRD4/EZGWEOKKjXil99obZYpmUlKhKpqbwHvHIv8pVLTz14cyFRn
	 Te2qvDUadcFhWX02LnGoqTyPVBuOLlAis2zvQdNoe95cRlRA34dPWFysJdT4pyZd17Lln
	 y1bJ4c/8yxVRKJn7DLxdgkdGJSQsqRd1hE63zdl6Br54zK5INuefN7RjKhm5m5+H2QQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Biha+Aro;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1C80606A330;
	Sun,  6 Dec 2026 12:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Biha+Aro
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796560091;
	b=17uTo7/4ox8iio97lzEZk6KxAhEAa+SXJ4ZgGfS1EQw2pPceXGv9YIwQae9gLt+SInoM
	 J7w14GqbChmG8k4NHaR7vDR1IEjmoKuDKNXp+vpJT+xeaa9T3do2urSoBM6LyMJQeycI8
	 i1OJ3mzyOrkiN2PrWsF2ya2FGXx3tPPWP1yL46j13eLb0pWTULCWzjDxpWhp6Hyjhh8jH
	 pt3urqf7urPCaMIF7CGx4yuvHZnBEtyTjDKDATKqGq5nBXv45g5qfFTNeSLUSsUKtJcqR
	 l6Pv15VaPb66H2lZNqcr+9E3sh58BCcR5k7P0/9cmgz+Jy3Z47kDkle3oC8MxqmQLDw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796560091;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PM9olZYwfftJXj/fd0kiWhk75y2zUcuvjLOofWY93to=;
	b=bJ3tLrhXmfVjLzA00ewuKh4LGvEOJc5Uwf/KAuIWSkPd8ISNBFjKT2dxOhLr6I1SFyUF
	 XKgOKkv7hwfgol0efTYWb5ArmEjjbNtEQCmoptJ9PuLliuxO5U3/lFanBs7+CPqCTluKh
	 yrdGctHQEzmExguRBAjK5isbOb9jafKhcp9HUegciecZ2+ev4ajclfzQZHYdYkioAz/nB
	 k4ejjK3J/KvXLnTfNBVhHbq9ldeTTcXsK7Va454R/XHLPbxwPQ9j8qfDNcvg6V1YMFpnx
	 CKPV5APRarth4MlErgwCOZ9xhob8QMCIuq06bVNk3s5zO/rnI3JyONA7xo6+QhxKeWw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DD51C1F0092B;
	Sun,  6 Dec 2026 12:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796560091;
	bh=PM9olZYwfftJXj/fd0kiWhk75y2zUcuvjLOofWY93to=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=Biha+Aro7z8m3p10LgucF67LpNXXgzBwMUKX3J2hMnqlY5pqSvmODsmHnBsK+l1DE
	 NBsaZQLm6bIRWF9c56oz3jYwd7aG09AUxhLjHWhvISGC8cwaKsz6ICPX6/besXmo7M
	 EuJ7UzzWPH84SlxzKqDQzxA18rFEu4/feHHB++OkgSEHWQ5scmQ2mZ+6HpX6XVEvRA
	 O0SjGdsDnR7o7nxurkCPb66bviazC3xpwthlkdc9PMAaAobyQb85dR7pkJguh+M5BG
	 D1K0Li+YOOMEGTAE/XkDrq88jNP1/K0IHUDaXuIeb81b9VGIgj8yy7Y1rBZ8ENHkEn
	 Yx7zC3suCl7lQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5DE0A5076C;
	Sun,  6 Dec 2026 12:28:10 +0000 (UTC)
From: Raffaele Tranfaglia via B4 Relay <devnull+raffaele.tranfaglia.gmail.com@kernel.org>
Subject: [PATCH v4 0/3] regmap: handle values wider than val_bits
 consistently
Date: Sun, 06 Dec 2026 12:28:06 +0000
Message-Id: <20261206-regmap-kunit-val-bits-v4-0-b8b9bac69d9a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XNS47CMBAE0Ksgr6eRux1izIp7IBbxB2iGJMgO1
 oxQ7o4DmwgJsSyp6tVdpBA5JLFZ3EUMmRP3XQnVz0K4U9MdA7AvWZCkGhE1xHBsmyv83joeIDc
 XsDwkqCutlFwFuVZWlO01hgP/Pd3d/pXTzZ6DGyZsapw4DX38fx5nnHrfPjICQoPOS5K1ItTb0
 uLL0vWtmD4yzRRafVIIJKzRW2W1cV4d3hU1V8wnRRWlMsagJkIvq7kyjuMDiMV48lgBAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796560089; l=2548;
 i=raffaele.tranfaglia@gmail.com; s=20261011; h=from:subject:message-id;
 bh=ebgJ/VOMEQFYsbpq2vPn51loSbpohN/4yNi4fvhBH7k=;
 b=TC3F7yKZE76gx+Z7dN8WQlW1SrfO8slaprIe9lTFgE9aNEU3hEzcT92jVdkpNpIr9Q3cqnEOx
 sdEd0b5flylBdAvMV4mbofQxr70MC6PldyRh6hY50gKruh4JXYrtKI0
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
Changes in v4:
- Mask the value in _regmap_multi_reg_write() in a separate statement,
  after a blank line, and reword the regmap_write() kernel-doc (Andy).
- Rebased on the current regmap for-7.5.
- Link to v3: https://patch.msgid.link/20261129-regmap-kunit-val-bits-v3-0-499917221d04@gmail.com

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
 drivers/base/regmap/regmap.c       | 15 ++++++++++
 sound/soc/codecs/nau8360.c         |  3 +-
 sound/soc/codecs/nau8360.h         |  3 +-
 5 files changed, 79 insertions(+), 3 deletions(-)
---
base-commit: e882421357bdd7c951f1cbdbaed4397b74219f7e
change-id: 20261117-regmap-kunit-val-bits-6473305e083b

Best regards,
--  
Raffaele Tranfaglia <raffaele.tranfaglia@gmail.com>


