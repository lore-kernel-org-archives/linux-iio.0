Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626254;
	b=BMHzab2hSuULvnz89lZ+e7IKoDVGvGKEA2uEX2g0/1trvbQn9wrnZNnTfQNXbJg0Ziry
	 s+PN6F5ph5RI7cN/+jmlnIf0dZzBKIVeUfjZPZyce62RJpF0bE+TNDFeFiJqB5ktRawtS
	 bE7lEKEB0FmPMqjMVjfgv0o5ffBBNX6w/8PBsMYwfdeDQQ0qTcjHDkORzrjxDP+BD7+EB
	 Dwr7uKv1cCWQ6wXzFuAW0MPerfYAOyqHorfyZYSFHr4kQOHgD+amUAa6A/nxTgKJFi1gH
	 17qYXj8eQrfo6EtFkxteAFowKAXZ2l7YK4hQ5hy3nm7vL8ytn96YgPnB+3EBv682ebA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626254;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=k1xx4h4OvNltSZs9SEZxMg2DjQHZFq5RnmaPmqYz9Wc=;
	b=48/1wjANwH/hUDjfoP6t0ue3KvtTWca5QSOJf0NwiTd7I7Q+e6aD3nNTKlUDHZESGrqG
	 eyIrZlBgRvN8loHSHusJpoz3M8fYB1MX08STZ45pqNQlljHRPggLpar9ariFjrHZAS6uj
	 g0QmFIW681eKRoiysnngwqnU94C2yZf6RYbRWf1lnt3e4E2eYUf5AFiFuyryf7s7yFr+X
	 rvn3bGzjtSWCfTsR7wavF4luFo7mcHv6bkrn/e7VsvuMjoTZdf6oV/9Gyg+WZEyClnvY2
	 RNyTzAAALjb99XgkTQOfgO61QIou6hWCfBSL4R6f1udu5Uhto//knDS1bsRMs9FJIAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xcEWtYV4;
	arc=none smtp.remote-ip=43.163.128.54
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.54])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E85606A68C
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 10:24:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E85606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=xcEWtYV4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798626245; bh=k1xx4h4OvNltSZs9SEZxMg2DjQHZFq5RnmaPmqYz9Wc=;
	h=From:To:Cc:Subject:Date;
	b=xcEWtYV427Jx2iZbojbH/Aa74caBzGuqYQLnLcKDyA6u7ztYlpmamQdLtdsRrIxLO
	 YhHS4lK0dywOqiZ/fw6tdHvJc9dM9ev77uQLtjE5a8LhLDWej+JCegl3cEl7aE6lIG
	 +3YEo4tA6JQ50FojVerfcIIeTbygwqERREzPl9ZY=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza53-0.qq.com (NewEsmtp) with SMTP
	id 60291884; Wed, 30 Dec 2026 18:24:02 +0800
X-QQ-mid: xmsmtpt1798626242t699rc62c
Message-ID: <tencent_75BDE587EBF6809D74472903AEB6443D1505@qq.com>
X-QQ-XMAILINFO: M2fYR77PcAoOofLCuSIwbX6XzqFmL0Ll22PXVROcygW+bz44uEaFNb/C61VLE5
	 p39GsZQSqTrlhIT9P+o+6E6CUoPlx810TW8Xh6NYJlhGAH4ozJp9NqJl6cITRJ73417SFJ1h3476
	 Jis5stgYkNrwyDAvjKXYKHgWJVj64YHBsMF5IHmsOgTiyNFc46iE8fvPgedO6g26u6fM5FFOjw3r
	 83BINpuT9ImFMAKY/XNbnETRifFnTOS8YmfSTCgRjMUmw6kVavffQwCuYlyJ1FfJdJqwE7B7o/2c
	 tVIY/mNCXBglhNM0fyR+s1EO15imf/Dgh/86PU+iw9VkIhO//L3p2S+KDQPHaFXKn6A2dw52Fc0L
	 LRLZQDp10IV6niNguqtMpSjrbT82BNmmJnBW10Bk+vfnPKwzSjDlxGz2eRJsnzeVELSLUo0Ph14a
	 0M+6rkKE5yQ5tt8bHyjajY57S575bpvTHKyLS1d6W17jX+gb7Igc8RUTZlG0v+i9kis8OhyYLgAb
	 2BjEwDzOeM7FBY5OcDHfVtTV8E72i2xu1hHUiZR/KjUN/HrpWE1VzmTEu0KKeGpv8Wbhmhiy28E/
	 YjAw+jSb+nFi2Uv+5xBRcqjP6MnKsM9WuEk0iA4KPMs272ZwuHbZUV604tgE0DEXDBmZvvDtZ/T1
	 RujNXMlzk4vGiAvTv7pW2p41xIz8jxsxN7rTHU72VIgYCtAXT/5dEnxVNrBOPgmJ/tXWGbzHFK3f
	 W3ooLvbaFBb9o36Fq5O+ThCc4VzXgbxczRqlwvIX+SBBFZAkXVa3M9QyTR7JehkMGJz/F0LfuG1a
	 tgF6G0oIqd71EfHB58awGQV83zkvCk8YGF53jz37mle1S91aq3kI1ZJY1uIzUtk2xvGYLiV3cxC6
	 RqbVAdFUhIs7EZipzN1v/HWyPkGk1SEyjaZRjypUPgtTCvWef9vBN0vLGL9RUDaYNZDUxRAQod4n
	 QlHfYlu7Xp6ZQni6lo2c5NQcU3wxgEUoha3DFJgYvmXHV4izrwPPKp8iiOBwQW7Ov9LSQ9DxTnz1
	 WnD7/+SAGtVsNUE4k7yvzG8t4YZ/Bz8M117EkR67hYvWw0CsJ4/PiG47QwikAaySLJSPC5DJbI4+
	 knpaWg85wXWu+Rfrn08kdisOzegQ==
X-QQ-XMRINFO: NS+P29fieYNwqS3WCnRCOn9D1NpZuCnCRA==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v2 0/3] iio: chemical: sgp40: cleanups and BIT() conversion
Date: Wed, 30 Dec 2026 18:23:59 +0800
X-OQ-MSGID: <20261230102402.147121-1-2653430692@qq.com>
X-Mailer: git-send-email 2.34.1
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

This series cleans up whitespace issues in the Sensirion SGP40 driver
reported by checkpatch.pl and converts open-coded bit shifts to BIT().

v1 -> v2:
- Split the sgp40_calc_voc() whitespace fix into a separate patch.
- Sort local variables in reverse xmas tree order in sgp40_exp().
- Add a patch converting open-coded shifts to BIT(), as suggested
  during review.

Congqiang Gao (3):
  iio: chemical: sgp40: fix indentation in sgp40_exp()
  iio: chemical: sgp40: use BIT() macro
  iio: chemical: sgp40: fix whitespace in sgp40_calc_voc()

 drivers/iio/chemical/sgp40.c | 74 ++++++++++++++++++------------------
 1 file changed, 37 insertions(+), 37 deletions(-)

-- 
2.34.1

