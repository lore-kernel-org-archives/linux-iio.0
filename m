Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797064281;
	b=qvu2AzbmHqF0uG0cYlHz8jO6i4ILwKVyryPjMS+0nlJgqkwg2DZduL418hBh1Hjel3al
	 i3y9Yi1vH9Yd8C5rnEh02+KV7JB96TnByVTfg5isLGgOTwlgJVaA7riXnqDzV1W6oCEtK
	 AD3cP8Qz1g/Bqrij3IgglnaQvVNIhv4iGOn5orvC/As6f37YOMlOHhfC2N2rBLGFjAy64
	 HCBkVOvZKA3fDBejOxELepMlROzUf3FT62nCGfcG7d6xOCgC01i6zrhP6WGeESn7MGTDk
	 FdtuBoP/lQ8IhR1mV3Sz+DC8TIioVeGtWNRmJzDygeYi5beelXYYQ471cyM4J9kTdTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797064281;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=VcBSVQ8EE1Bf5i7uJTA41c9sSC4QIE5Ut0IE8+YVwbo=;
	b=d4y1LCB45ZfrjHNduAMzUATU+3e/NerUk3b0TqXZvinSjc9/Io2PVPw2wdQIOu+LEGk0
	 715IfZxJwKh7J9p8skLwAaVMRQv6K+L/7H+jYVeuSiiSb2UDzqB5QrQyyx80E4Zx6yXv6
	 KodVf92F9Zc99ChRmu6Jgqe5suK2vCYJI/jECcf2Wc4yo/VmNB6c9/4NKR6qxm6iJO9Fs
	 zsqZEWqHLNmqY5/puN1zIyzTeK9w5Z3/60D9KyorSKsfBt6e9rfERDoeaixOTa9zG4T3X
	 cjY59MjuH4XF1hZFjnPct3rkh8jz21UqE8cWujj4wlA6KXM3VsTjbHmvimEsoUj4KTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R31ElliB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D097606A327
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 08:31:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R31ElliB
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797064281;
	b=G58TNjIquoUvaXRjT7LQedG7pP/DDCT2AlK8h3j/LS/v926IXh2seAF4/QQ4pQ+ts5yU
	 NTcl+0DN/Nsj1WadG0dqwSCkeO3JC+reD3a9R4muSlUeytb3nY3SB6oBM3cS9jWKf5C6K
	 Qg1psP02WpfgOaPlIdVlURw1kkBd+b1AQ/VoQM/mNJRnFRvwBH8V+PDfFUhNwRR1sZyDn
	 JHQuHnA6EBMKfxFJRMah6J6uQuEE9W2cu7XLwXdh+ZvnkzIfhEMVLu0e/dCvzx+uwSeqL
	 8YDbabpWvBH6PXelZuoRSKb9zGVZXwrvwUGK4pbaNitRLvdDFncbtqG9Big1vcfwsAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797064281;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=VcBSVQ8EE1Bf5i7uJTA41c9sSC4QIE5Ut0IE8+YVwbo=;
	b=a55h+ImgzsDeH82tj0NVtYmr2hiphHkrSQeVIeFAbPk/i1LRE3hX2AcIghLOi4bGctxj
	 MqxXmDoXHHqyDxcqyB37tKa6xogrYyB9oZo/pFdG03DfXd5iP1NEjQh9jmQn3ZzADfJ31
	 ijdQAKqI9AEzyB7SK/cdf9m95ibDkkwdtcManGso7PQU8QIaovhWAJcqsTd81BwcRd4We
	 4NTVIBHswkieytbqhOVKEaoYNvizQQIyfsAXdzSHbos6x0LvEUd6YyfVasRKs2HCCdOlP
	 AfJO6bsaqTXMM1WCC556+BAOfxOgqxG8pH7P3qQtrd77oR9jEKDmP5GTgVdWVgt9zRQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6F671F00936;
	Sat, 12 Dec 2026 08:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797064281;
	bh=VcBSVQ8EE1Bf5i7uJTA41c9sSC4QIE5Ut0IE8+YVwbo=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=R31ElliB2wIHgxz7osui3lRcO4SepWXnHHWV3plWBaUwMoPga81snZfiIxcQTdkRE
	 rpHUkOnSkRUkOgOmnWGw2VEyoHdrt48DpAODLpBgf3JwnP14YwtafyyRlROWBoOPZI
	 He0uO7TdkoX1O1ywGNpXyT6XuGYGaakPQFtqc+FlJ2ncAybVXh8fqkeDgCnML8OKgI
	 frk5U25C058S0yzoHjULz+jM6XJDuuSLHhTZXT3AB39cPxZ7ih2yrxnNDq2UZCs617
	 m40g52eSwvxDyGfCEoP3PcuL3sriNJItH3Nzy8C2QjfUbTIlRaYf67QrIAQeLJPeUT
	 31tWvQ47a1WRQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 068E452D2C;
	Sat, 12 Dec 2026 08:31:20 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] iio: magnetometer: hmc5843: mask the rate code and
 use bitfield macros
Date: Sat, 12 Dec 2026 16:31:19 +0800
Message-Id: <20261212-hmc5843-rate-mask-v2-0-bbe4785cff0a@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAFcGHWsC/32OQQ6CMBBFr0K6dgxtrTSuuIdh0daBVi2YDhIN4
 e5SXJq4fJM3L39mhCkgsVMxs4RToDD0K4hdwZw3fYcQLiszUYojF2UFPjqlDxKSGRGioRuUUqH
 iWFmrNVv/Hgnb8Nqa5+bL9LRXdGMOZcMaQrDJ9M7n028yC1n0gcYhvbd1E8/Bf0MmDhwEOi21a
 qWtdN1FE+57N0TWLMvyAWGwZsvtAAAA
X-Change-ID: 20261207-hmc5843-rate-mask-035e51e7bb88
To: Jonathan Cameron <jic23@kernel.org>
Cc: Praveen Kakkolangara <praveen.kakkolangara@aumovio.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 linux-iio@vger.kernel.org, Maoyi Xie <maoyixie.tju@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797064279; l=705;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=Da5lUoSaPV8m5w/upbChVb1wlh3g6aQ2prydnBLyI4s=;
 b=6c1El/GFURhUhs5WJ/MCPgf9BhKEB6AFrU8aNicp5K2FBrR2KOWYloAx7Pw+v04jcfhDLk1c9
 LaO/XXiXK33A0tZ0D/JbckJfNIKRGQ74HcoWj2gd4VaUVgS1DPHKmPL
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com

This is the fix from v1 and the follow-up suggested in its review.

Changes in v2:
- Patch 1 uses FIELD_GET() and includes <linux/bitfield.h>.
- Patch 2 is new.

v1: https://lore.kernel.org/all/20261207-hmc5843-rate-mask-v1-1-2ec8385f3b78@gmail.com/
---
Maoyi Xie (2):
      iio: magnetometer: hmc5843: mask the rate code in hmc5843_read_raw()
      iio: magnetometer: hmc5843: use FIELD_GET() and FIELD_PREP()

 drivers/iio/magnetometer/hmc5843_core.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)
---
base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
change-id: 20261207-hmc5843-rate-mask-035e51e7bb88

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


