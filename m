Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.58.211
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382026;
	b=Bg9vpEFDwzGsL4qJWrxWQdJ4rPjHZKBCGyYqhG/vh4ObuO+5v1qVYQYUyy6167s+4xDF
	 hBmTUYPAqzY4uytVP+jgBySVOEoeC+GMvKF5cSbBlsht9JxGkZpDcJEormrtFI610hQPL
	 X7oxRgjoKm8Zmz9Zoyzgg/4O/jMRG8NzzA58y7iu4VO1QxMPi5d1cv2hAReR1U0qSb5ho
	 UBfaTM0wifkL1qrwmxZXw7MuNJYyAK9FZDcgr95ko5i3Zq2j8+/s22OyvxDkc1uUXsDvl
	 I/E4aFvahFzTXgCQJ450B/JRfc6DWxKEHd2d9taNmHZyD/RlSKVHZ3AWpFqSJd6Pbbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382026;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=405WPr/Ei7SyAkSjMwS7xjcl439hxREjwyHqGTXgRPQ=;
	b=vqqbyUOtbo1Q1R7nDEUyZS4Gk/L0UUzV9wN5smTkInIJBl8jBMFyMwssFUO+hkqdNJwb
	 VmqPIAsKSDSIAio9mtYeCy/r+S209b3Hu7gtnNWfkmPblBPcP/LOeKGq8ZFfC3imqzo+0
	 eTsJt/V0dILr7K+FRKd/OpjTjJQppMb7IAkcGuIQ3DVWdjF+4KDRgvJx5VzMiA6mNC8Jq
	 +wwapKV10hE/7bjTVJav4OE2klrpBQv0MaWmFb42L05X09aacOSt1wmHMd4z1+M9BIBPC
	 V3XvZ4+Z2gbr1D5ATT8bcjUyq+U5gpesoCDJlhfLadCe9+jNEnIbfN9/29DY86SHMbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w8aqTqLF;
	arc=none smtp.remote-ip=162.62.58.211
Received: from out162-62-58-211.mail.qq.com (out162-62-58-211.mail.qq.com [162.62.58.211])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67963606A322;
	Fri,  4 Dec 2026 11:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67963606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=w8aqTqLF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1796382020; bh=405WPr/Ei7SyAkSjMwS7xjcl439hxREjwyHqGTXgRPQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=w8aqTqLFdn5LjdGQ3C+2y7PK1GBi7evzyqXB2vWJ+zCucYo/S4mhbwysaUonT2ZCP
	 cPYLVNDYzLP7lz/2CgeE0NgpmIY5sHOW0Wy0SbmgUykf2lgKfatvhhhnJkqgHQmCcP
	 Tz0ltWpaiK2vNGVluOIcgvGCfUQjbyMPCIKyvhQg=
Received: from [192.168.123.32] ([122.191.232.216])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id 11994A6; Fri, 04 Dec 2026 19:00:17 +0800
X-QQ-mid: xmsmtpt1796382017tulc044yx
Message-ID: <tencent_03014C0B5D885E066656E844EB021352E109@qq.com>
X-QQ-XMAILINFO: MFkgsonL4eTuZ8ND/VHZGgjWH+PEnIJWkSrxLhuBlEzueQt9UdVasCMoDxPd4o
	 q7eMO7O/XKb+a+lY1/QXRIFIDPOE9bLheW+QSRU2P17leecGwGeHUjbSIvsfFnEZEWmKUE38YJIz
	 1g5I1ZZjihYKMEsCuiiYViZU49PWN2rf48Om57aGmRr6RwhJWkdhP8ttpAosJfSLz6015eMVU46U
	 9TySY88SAm4+6eTxyis9U5YGxIFMZHoNQY65JtPaldv0ltOGXVqMX4J6xrRPZ6IW0ZXtjFeLdDE1
	 MxXcU7iBVv2pJXfr15jJNOPfZCBsTLOeY5hGiPQqkiuwM7+/o4jWZ2krOPYkzLEGVIsuAy1Pv23U
	 f4ZHuf4PWJWYnlgQ0Tbw2BBgUELCulJOBQVI9WvHLe2wZnpTJREp5e8d0PyKwa6Md8pf1p1IX6h4
	 DrtS1yQNNt4kn05zPRHPct8ZcjkNZxaiKAc7BEnQTlvEj4eDa/wqxstccmEb3s2+PPlYV4pBb9lz
	 kYkJBFKz3MctGZ5S5XIL5UVlcL/f3MicZl1yVy9PdSJeCqfc/rm4AvVAa4oSanW1coSk9OklQeAt
	 AoXZKDDfsuRi0L30lCgKyF03iFBMDvaFq938Q0v6l+dEsS2knSJxKoEECbmXSOJ4fucwS7fDtaUa
	 kqu6Kt4Eh6s2bh5KQw8tsk1d+iFk30e3MiB2fG0eYxgeUmAQB6FyfFPQEPLC4+ZZrxNAJQ3W22mL
	 /BfYsN1p4U8ImSvtpsEO/Ii9YDNlBbvxfT430BS3/nwM+rEda3uUSP5LCa5N2oBhjwgZ4vkGqWQj
	 atDo+CAgFTJ1UgV2FD38RFQ8Hm57EZDxGebapXVJps3eVp91CP8KMgDnlOT5aj9o8CTMYED5efoy
	 qvH9XouBZr24Jw7k0plRcr0yyVmZRr1xQsaqfeS/CwI744NWcP6csiUdkouT0rJHIU8R8OG+JPqK
	 MqcMOA6nvYFv6xxMXgs0AuEaN5bU/rJW9ruLGgnHLRvKtmnnKnDWyPQ7l2K/otpfJK93mLhgIqEl
	 unyRsAKvVm/C7Ey0hPdXfD5D6asQNQqcQMWFuiGA+q+difJWqEy15q0mzwiRBVBjrsUVaW6qV3K/
	 XSdPJ7
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
From: NanamiKite <nanami@yosoro.hk>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v1 2/2] iio: imu: Add driver for QST QMI8658C
Date: Fri, 04 Dec 2026 19:00:03 +0800
X-OQ-MSGID: <179638200374.238669.15414140914697195947@yosoro.hk>
In-Reply-To: <axKMnSvgykw7nF9s@ashevche-desk.local>
References: <20261204085504.184447-1-nanami@yosoro.hk>
 <tencent_9200994207A2F601959504D19340EC540707@qq.com>
 <axKMnSvgykw7nF9s@ashevche-desk.local>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Andy,

On Fri, 04 Dec 2026 11:49:17 +0200, Andy Shevchenko wrote:
> There are some mistakes people do for the last half a year for IIO drivers.
> Check the mailing list archives and act accordingly.
>
> In general code looks okay as for the first version.

Thanks for taking a look! I went through recent linux-iio reviews and
newly merged drivers (such as qmc5883l and qmc6308) and spotted several
things to clean up for v2:

- Headers / IWYU: switch <linux/byteorder/generic.h> to <asm/byteorder.h>,
  add explicit <linux/errno.h> and <linux/time.h>, and replace
  <linux/device.h> with <linux/dev_printk.h> and <linux/device/devres.h>.
- Drop the redundant struct device *dev from struct qmi8658_data and use
  regmap_get_device() instead.
- Keep dev_err_probe() and devm_add_action_or_reset() in qmi8658_probe()
  rather than mixing them into qmi8658_chip_init().
- Use fsleep() and add the datasheet t0 (150 ms) POR delay after
  devm_regulator_bulk_get_enable().
- Use named initializer { .name = "qmi8658c" } in qmi8658_id[] and clean up
  blank-line spacing around guard(mutex).

I'll wait a few days for any further feedback on RFC v1 before sending v2.

Thanks,
NanamiKite

