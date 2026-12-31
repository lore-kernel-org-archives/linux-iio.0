Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699942;
	b=sT4/TBBu654YOuQ9BtiEB+ibWNiPIhDx4Salwaa0JexZ3iS3sZUltg0xbMD/f/xubGCa
	 KA8eqQVTJMQlf7pyg+ylfYzXKdu8h8b20r9DX48GkQleqtNDwIKQ6CnjkD1p1+pTL3Rw5
	 VDDlm7Ah6M+0l12V8kgyO1jIICh7Ja5y2EbngKc0vQ+zPZEdlKGCBtg6Jg2jehYq+T9E+
	 y1SmjOYaF3H2GUB9vz6+uwPzkemr5RHtKUEWWtvWdlbGcsiECiI8fgNh+VOl67UtsLCzH
	 wV8KEhZsey80RCQ8w5hDx/u2BXLI/59FWFnQGyZS3hQUPS+NMfZgaWOqkfnYlbQgk7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699942;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=HNOF+g7I9d0kBrxMAGIUk7yjgqWMjUAdt/OadgX8zJg=;
	b=yrsPRhGwnhxe0ktIAYnKi3YVBI/D0KjQYOVNUwA1lbOu6i2tdMzbng4T3ggKGisn817f
	 aeq/q+f8vefd310Iufe/cyXmZ3DtVTChnOCRrc00+EqBjR6seEOJNUw3rAT+jDq3G0Dt9
	 KG+8+9T0L4evN5OP2DIbxPWf23xcBUXFcqjxtkBGbWAkfJIGdLTLgMFkuuAJPulC98FVD
	 xdRibOB0snwu698nX3p5g5jyP3Qqr/jMB5xHCiupLlMM+hDawsiKTn+7PmglL2kUBZYDc
	 VFwIe1L/ISQ4EQIWIRRgFjHOlhA1qXvn856czsnAiL3mzfUr2a6atFlvHQ+FESG6/VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iUkC2GSR;
	arc=none smtp.remote-ip=43.163.128.44
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.44])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89839606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 06:52:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89839606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=iUkC2GSR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798699938; bh=HNOF+g7I9d0kBrxMAGIUk7yjgqWMjUAdt/OadgX8zJg=;
	h=From:To:Cc:Subject:Date;
	b=iUkC2GSR5Gv2uxTOGTPU2mrVk1SRczljuROtmPkHXnH8eIEN9HjfB80CUNjO4QZ2y
	 8e/NFXW1UkPP1mVdC78uR/rsZ8r7Y3Fx4FoYVlDChxuu8ftf/fJTmnePoxq1im1SiZ
	 WLj0Rs9GYLNj+RIHQIa7IK4evBeMv1PGdOH9o8GI=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrszb43-0.qq.com (NewEsmtp) with SMTP
	id D0F9686B; Thu, 31 Dec 2026 14:52:15 +0800
X-QQ-mid: xmsmtpt1798699935tby8k5xfe
Message-ID: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
X-QQ-XMAILINFO: Nte9/BsRzcsz4KV7/QG0UUbtYuHaigWqQ8H+Qf0UgKzkBRh2QCRFuHmItewK7c
	 5ViqcSIvWL3JcJRrv3rKOzNhbJ3J/+8t0KBlV3xuWCAT2IXcxUBw5PqzLYmF0cTTAImkshX5+ExW
	 wsRTAKehI3/PyikSaLmxP2t1HrhJ+vuHdCV+LG47IdBc6f4c6ZiLPsle33aV3fOOgHLmdUaQdtwv
	 qcXFfJIwJt7PSzkROlFI4Sj2Pv157iPjnVFttPSWqsn4qZZQa7OSRJ7BZpdqAQznBlUlrJrNbwed
	 HvnWw+U6Xjv2YyHujTkJkjpF9wtVj9sh6lX6hM/PIm9u26JapwuKDM4VhSgQEc4QqKqNmH/x0Eug
	 E8GMQ1RuA4DT19RNUr0F8ajII+N8WhK5UQL8rq4wMS06VWfeIN6ox/Iao5afF42b1RjCudijG3i4
	 js/dsKwoYGjVrKKdaCCzFnOMbwZVJRlIwVauJgOHvGikzuZzuuOzTroaFgaVCkB2Mpc4R+fTX9r9
	 rr5uoKw8wHS8VzbH4j6K04rGZHbN64N0WSyJRTPw35jzkdfVkeAcMGiy7lNEZuzc8ZbM/cGDQk4N
	 wieFh2JRgMcJuM82gjPS+dqPGwhcD+htAsjqrCp6CgMFoycD3UR9O4A2TBIm/D21ZSVBOKYLv7c2
	 S5ZD/B/oPkHBPP60sIx4EukNGWh35/SwuBKpLJNDhrYLRRp30yjxJXv/FWjI/2P8wxThaGjVHCLI
	 NCYd1P6xRN9L5IDmNFTrhpupEJIQYxNuT9mU5RZkpWGy5mQU6R9BLDRwRZQFEMtntKnF1OSVg9Ey
	 +V0F4P0NO+ucYp/7Mmuj4snNYujs/ByEwpHWOGhxgN42hoKuZootmRH5QzgPtCJ5/wmOa8bA9U97
	 nmkXvssYKInV6xnM1W7Zf5+ewEbWAwSx6JFpS6FLouXprLLG9FuLNJ6q+cikDlAM6G7DOlPUdSDj
	 BvQy1Rmjqspt8dguWJzTDo1ZKFce3y5AT+hhO/pFIyZA6a3eKdv+496IaWdp+9mUZexbHa4nXo7Q
	 XitRp/dHws/4kwHw0ykr0huUAkPAz52/YNmLBepzGGvrkVXfQKht61HEu6qiGpqcyWQCQ9NkH0Vu
	 oE4Bh10sqTdjW+Ey7b7SmGfWlMtLvcziQBJpjELEWyCYg9kWY=
X-QQ-XMRINFO: NyFYKkN4Ny6FuXrnB5Ye7Aabb3ujjtK+gg==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v3 0/2] iio: chemical: sgp40: fix whitespace issues
Date: Thu, 31 Dec 2026 14:52:17 +0800
X-OQ-MSGID: <20261231065217.10235-1-2653430692@qq.com>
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

This series fixes whitespace issues in the Sensirion SGP40 driver
reported by checkpatch.pl.

v2 -> v3:
- Drop the BIT() conversion patch. BIT() is intended for bit masks and
  expands to unsigned long, which changes type promotion in the
  fixed-point calculations.

Congqiang Gao (2):
  iio: chemical: sgp40: fix indentation in sgp40_exp()
  iio: chemical: sgp40: fix whitespace in sgp40_calc_voc()

 drivers/iio/chemical/sgp40.c | 68 ++++++++++++++++++------------------
 1 file changed, 34 insertions(+), 34 deletions(-)

-- 
2.34.1

