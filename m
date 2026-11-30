Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997620;
	b=2fXueELcleFS1I6Tnutl3bVc9SK2Sa8pkcqTDqke3eD0+NnS0lrRdTH3HPkLRC8e70u3
	 XpiFqtZe6TswKabLVpLEdh3GQGJa6c6mZcw/7FcjvQia0DjSJpmahjJqYEk+neJTtyVJZ
	 DFa1xX/knxetV+sbzf0/FANxsceeiJXkr8MIB++NwAO5LPuAnCONwWY4zFras+3+CaUM4
	 8PnQhcTGSK9S7pR7KET0siRKXncWv0ovMEQQRx30BS5AnHMcNtWz58V+LCAwGCHtENsBF
	 b/IDzq1c3aEXQwQ+SQ17GdvDFOPef3JL87nnKMAcBqeZsT1xiPOFExRayDTsdHwmRwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997620;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=s5cy10FHMlgp2oiBf/fPTOjHIZiJLsBD9sScyRXwBvg=;
	b=slKF20jQTnLVJN1tYkQ7HGj3LdoCICHAkYkf3WEwGF9hvfg7Tm0PAAWHmIc3TdNhPira
	 9y90T5vA3Dvtwk+dHJrl1p6vT+0kb8BlLTBhbYSamrGgbnHiBjQL4BRT2psODoavjvaEF
	 ZX+HMIhZ5YcOb/VCWFjSxnpMn1SRPRblhoD/fE/AkSLoCNyYR90TmO+TaryvBkoY9Gb72
	 t0//scI0FmTnhZThQ/zFVmb7wk4DitepYQW+S1exQIwnKdf6LUnFdTTz8EKdHfxDYGD6C
	 SIYEH4Zl7n+KYVwh35UxMTUrw0p7mmFlxyD4LsKSJ169HLr8S4owKmR/Y6+UDk3H28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6WNl3p0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CCF5606A31C
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 00:13:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6WNl3p0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA1F51F00896;
	Mon, 30 Nov 2026 00:13:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997620;
	bh=s5cy10FHMlgp2oiBf/fPTOjHIZiJLsBD9sScyRXwBvg=;
	h=From:Subject:Date:To:Cc;
	b=I6WNl3p0/WhtfJoWggDglsbxIyZzt14pNfJhaw240BGFlcotwZ2x1zra9BpHs5nw+
	 x65yRI1MRebozYU+aqOyQ9QcdwMCdi2e+QRSei5FXfd+i8BD62du2QF7roP27hmT9p
	 T0ZAULc1G2yE6cvPowpenqngoWpiiBxlx0y2IfX3ikL2i7F94MdNIwYqpmrhCiMid0
	 CdOtr1EUj7PBOU/1u6uic6bNu8QQxtPJ3HtHi0j4qhhOdiIUnrDCB+9PtHLYCyxfv4
	 3+zdGnIhmVsNYV0fO07eHX36WuovYsufwZUHtCcIHT1NEHVvnz90KWaT7Iu8ARa6L3
	 +IhvEcUxW9E/A==
From: Jonathan Cameron <jic23@kernel.org>
Subject: [PATCH 00/15] IIO: Immutable triggers. Close leaks in registration
 and use more widely.
Date: Mon, 30 Nov 2026 00:13:25 +0000
Message-Id: <20261130-messing-immutable3323-v1-0-f44aa3082603@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WPzW7DIBCEXwVxLua3xvYp71HlAHTtkho74SeKF
 OXdi+2ql15WmmXmG/aJE0QPCQ/oiSPcffLrUgV/Q9h9mWUC4j+rxoKJlnPRkwAp+WUiPoSSjZ1
 BSiGJbHsjuOvflRS4Zq8RRv/YuR/nQ6diL+DyBvt1RLiVWpgPG97IZi8c0L+6nbZX3TlhZGTcG
 C2NaUV3WlNqbsXMbg2hqWPDW5OAbAufB4Q0jK1jArSQbFR6dD0XzjLXtVZrwTquDChl1V8yR4A
 BTTVMaZ3NN8QF5maNE70WS5MLdPZLedDjYfPQi3dCUu/XpipUr8r14/j8ev0A1JXSFmUBAAA=
X-Change-ID: 20261129-messing-immutable3323-369a21c95432
To: linux-iio@vger.kernel.org, linux@analog.com, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Radu Sabau <radu.sabau@analog.com>, Song Qiang <songqiang1304521@gmail.com>, 
 Siratul Islam <siratul.islam@linux.dev>, 
 Lorenzo Bianconi <lorenzo@kernel.org>, 
 Alisa-Dariana Roman <alisa.roman@analog.com>, 
 Ramona Bolboaca <ramona.bolboaca@analog.com>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=6041;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=kigvLLknwCLyQXNAq5FjnBxHRH9f5adbFK411PpeoKo=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDL+v3kKJzjAYSBrR4DLH0phsniKp8tjODeCJH
 c72JAM9I+SJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawy/rxEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiBwlD/9YyirWIfYF3TKI7hSH/uaMmwDNNbKRN9wKOJao36/MEhb
 cDMSyeUtgQ1q+TX+slPSm3Qv1ZMh3SMntqrl3cgA5b+4Q3/hIJ9ppn/uEcx2RwgRow8Hp90Lzuw
 q9zHM4kdoR6tjRU6Jn/M6pkAvNaLoYiwd4hnl+wRkkqm35VWcP4SJz+0wJyd6eJAA3+jY/HtGhe
 7y0UOIQE2LGqc9T+hj0piYjH4IOe/rYKQJdoe5ezyn8rmW+/Oe9sD8Jk/X1Nz0RbUE+1HW8jGSc
 c2k2hluoRSdSVUGV6iaXxepIx9DadpDy//Nbr53aeMWYxodt6gogwh+yjDEkcLzZvQ3CeW97h0M
 5xYiez7kV2xXBSN1WRvc0EYHSNyFW4UinAZMTKqqjDBg2o8GNbPjQ0Xouh/nn7M1NAMKxymNEjm
 Fq1O1bRqj198yEnRap6sa0VdzuoqSISbXyNdcz1XTw1gVAyCZoNeMZEcw1yKjix4XMAmsSvaKrG
 nffbRRAclVxkPDsEoZ0Awc+z3cyXYVMP7PU7IRYDjwiuKe4POUaDe8+LQvvNzSCHlvYZQXPl6Iw
 s2nM5TyyjNMspZJpqd8MpJDRSRisNGkybr8lq4JaALvPBNY/DOk35g+c8rLwt7KvSiDcNN0UJmo
 JJAPhbkJK7Xtyr2Vle1sgSETNv7N0s0j8h0WLjQ==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

The first part is simply the equivalent of the work already done
with default_trigger. That only applies directly to the dln2_adc.

The second is to consider where we would have used immutable triggers
if the concept had been around at the time. This set of drivers both
set a default trigger and have a validate_trigger callback that mean
they can't use any another triggers. The subtle difference is that
they can be set to have 'no trigger'. In some other drivers that no
trigger state has meaning (typically use a fifo). In these it does not
and is an artefact only. The reason this series as an RFC is that ABI
change could trip up userspace software.  Hence I want lots of eyes
and testing on this.

If it turns out not to be a viable path we can instead just convert
these over to setting default_trigger and leave things otherwise as
they are. Not as elegant but removes this potential ABI related
regression.  I thought I'd give this path a go before giving up and
falling back to that!

For the kernel tools/iio code we are fine because amusingly it has
a bug that means the code that is meant to clear the trigger doesn't run.
iio-sensor-proxy is fine because it doesn't check the return value of
the clearing write.  I haven't checked libiio so keen for someone familiar
with that to take a look! (I asked an LLM and it thinks we are fine :)

The third part is the lmp9100 'special'.  This device grabs an immutable
trigger provided by another device.  The reason is that we need buffered
capture from an ADC that this is the consumer from.  It needs to do
some delecate ordering so it also needs to driver the trigger for that
devices.  There are some 'challenges' with this driver that may warrant
a closer look in future.

---
Jonathan Cameron (15):
      iio: core: add iio_trigger_set_default_immutable()
      iio: adc: dln2-adc: use iio_trigger_set_default_immutable()
      iio: core: allow writing the current trigger when it is immutable
      iio: adc: ad7606: use iio_trigger_set_default_immutable()
      iio: adc: ad4691: use iio_trigger_set_default_immutable()
      iio: proximity: vl53l0x-i2c: use iio_trigger_set_default_immutable()
      iio: proximity: vl53l1x-i2c: use iio_trigger_set_default_immutable()
      iio: humidity: hts221: use iio_dev->trig in iio_trigger_notify_done()
      iio: humidity: hts221: use iio_trigger_set_default_immutable()
      iio: adc: ad_sigma_delta: use an immutable default trigger
      iio: adc: ad_sigma_delta: drop ad_sd_validate_trigger()
      iio: imu: inv_mpu6050: use iio_trigger_set_default_immutable()
      iio: core: add devm_iio_trigger_set_immutable()
      iio: potentiostat: lmp91000: use devm managed probe
      iio: potentiostat: lmp91000: undo immutable trigger on unbind

 drivers/iio/adc/ad4691.c                      | 34 ++++----------
 drivers/iio/adc/ad7124.c                      |  1 -
 drivers/iio/adc/ad7173.c                      |  1 -
 drivers/iio/adc/ad7191.c                      |  1 -
 drivers/iio/adc/ad7192.c                      |  3 --
 drivers/iio/adc/ad7606.c                      | 20 ++------
 drivers/iio/adc/ad7791.c                      |  2 -
 drivers/iio/adc/ad7793.c                      |  2 -
 drivers/iio/adc/ad_sigma_delta.c              | 25 ++--------
 drivers/iio/adc/dln2-adc.c                    |  4 +-
 drivers/iio/adc/max11205.c                    |  1 -
 drivers/iio/humidity/hts221_buffer.c          |  8 ++--
 drivers/iio/humidity/hts221_core.c            |  9 ----
 drivers/iio/imu/inv_mpu6050/inv_mpu_core.c    | 21 ---------
 drivers/iio/imu/inv_mpu6050/inv_mpu_trigger.c |  4 +-
 drivers/iio/industrialio-trigger.c            | 62 +++++++++++++++++++++++-
 drivers/iio/potentiostat/lmp91000.c           | 68 +++++++++------------------
 drivers/iio/proximity/vl53l0x-i2c.c           | 12 ++---
 drivers/iio/proximity/vl53l1x-i2c.c           |  5 +-
 include/linux/iio/adc/ad_sigma_delta.h        |  2 -
 include/linux/iio/trigger.h                   | 37 +++++++++++++++
 21 files changed, 150 insertions(+), 172 deletions(-)
---
base-commit: 7ef6c02e7230f47fc912cb0c86b7720814ae44b4
change-id: 20261129-messing-immutable3323-369a21c95432
prerequisite-message-id: 20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com
prerequisite-patch-id: 395dcce76e0802ec04f53ce6c72b00ebd0d5d399
prerequisite-patch-id: 0fd8e639fbf994a926f53b9e5061e41503cdfe08
prerequisite-patch-id: b99455c14e8a05b76b18cc731c2facb355a3fb46
prerequisite-patch-id: 957e0cc96c42f292fdb76bb331e381f8c0a51607
prerequisite-patch-id: b93d28d2bb81d48b6b268773de89b0a748ce4eca
prerequisite-patch-id: ddebcd656fa8344fbfc9b50778679302cf8c87a2
prerequisite-patch-id: c7248b27faf9d78c3470699228803472264d9b2e
prerequisite-patch-id: 71a16d6ecaa05483dc17c431330ed08fb3b28fdd
prerequisite-patch-id: ed6ff8f99c77d07deb748768ce458350fdee2e31
prerequisite-patch-id: 950d5da771e575a7f01bca2561d1723c05d56b02
prerequisite-patch-id: a3f7613afda381afa66d6f798c1ba6c2329e9828
prerequisite-patch-id: 6baead8547cc63e04ddb10b7c0c78da3f6236cae
prerequisite-patch-id: c42539f00c54e1b95d0fa18833324908fae3b9c5
prerequisite-patch-id: b36164e1664d7eb313ce161b19471ad02129caa0
prerequisite-patch-id: 426447af229d8978e8922c7b3b56ca69b6cf8123
prerequisite-patch-id: f306103b25521bdf5a6e2f6df2691f8f932e949c
prerequisite-patch-id: 5cf31841531caf2ad7feae2b00838463a0040da7
prerequisite-patch-id: 3de5dfbbecb176ffb43471b8b24a467a8346662e
prerequisite-patch-id: 4f9cc97eeb18ea6c08c463f0e7a16ab187ee3c2f
prerequisite-patch-id: ebd3ac3a95da790d77f11e93c10ffb30109f28a7
prerequisite-patch-id: f39ea542c2fdaaf651e553f6a450910b75d3db01
prerequisite-patch-id: e7c36bbd76c0a88a14b804924865fa5460065501
prerequisite-patch-id: c30e8f8d90a8acaebc58990ddf4826ec6b7e9cf5
prerequisite-patch-id: 34f658a23f0d01c287b21f083f2af1d1ddd87beb
prerequisite-patch-id: ac27a967cc7164bb8f61a86b51c4e24b5ac94113

Best regards,
--  
Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

