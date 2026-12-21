Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.191
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829925;
	b=RGzQm0gRdxmDidGUIJV62OhFn72oMeuNsHVF6dCBD6aCedn5MqFozdgRC67wdzPKzauk
	 OvZfw7f4kfSCR3VZjhfXBAlNw6pNmqhxliKgpHQTBj4yeEBbEpiWNPYC5k5l6CCBRC+Vm
	 Lj8VpNb9W3BNp4GtaXxP44j0Y7Qcrly2yj41AvdeALTdAljX9VhLkwrBcOQbC9TH8J0t9
	 KkYl/oX70Nk8MMDZEVYjXReQN/VfcGVEdxsN0JpLvXbQ78lN4eaM8ifgd7Kbjeu6qGFG7
	 uG19oqmBuf7IK3YaGY9uMkmTCHN5mFfZnRHFdlWNfAHoood/V0W4anWJy0bHfJVFJGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829925;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=0Hr7ekup5TtR1b9pjLr0p4iqYOvJK6G1er8uaqe1RPs=;
	b=Mbt+eY504hBYYi3cyvKKS3sNnA1+2tbJgihkrB8z4TTX6C9SRzOFrRNS27smmixUqH2N
	 8NCdJaeCvf+AOaG+z/N4mnWrG6QlwJBFSsBWD0VfKHb94w6rEW9cswYubj/mEndBkn4jb
	 pr/4SBR9zsxAJNHltIug3YW/+CvZwtRbpM15aH89m5k8iPY7eD+444E8Hj7rVby87WqHc
	 N1jxjYzy+SMBg4NblG/0teYCBIdL0YyYiO6Ps6brA7iMtux7uoYqcp41LrLVkA3arX2Br
	 FG3IVJOdY+DbufMCbBfOF9DafPoe4dElVP4b7eEcCc92DmkfBCoOGCTFoZ7ciGBtGlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=yosoro.hk;
	spf=none smtp.mailfrom=yosoro.hk;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ermF0QWJ;
	arc=none smtp.remote-ip=203.205.221.191
Received: from out203-205-221-191.mail.qq.com (out203-205-221-191.mail.qq.com [203.205.221.191])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A2F1606A31A;
	Mon, 21 Dec 2026 05:12:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A2F1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=yosoro.hk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=ermF0QWJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797829915; bh=0Hr7ekup5TtR1b9pjLr0p4iqYOvJK6G1er8uaqe1RPs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ermF0QWJFqALwb6d+fRXmDTIp7FT6EQ2tUj2u/fAQUvEi8OXcUSmOEmR1ri3SVWWl
	 3RzTDpkhJIpi00LC3cbCSVLoAnUoHpKk1t5YwOXG/5vUwR+VH1CG2rQgcEpfKR+3U4
	 IjRxJGxGrD54EjI3LdmLrAqgDzve1aApLfV9P3ac=
Received: from [192.168.123.32] ([2408:824e:2703:9a11:534e:5a92:e3f7:7e0b])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 2F410CFB; Mon, 21 Dec 2026 13:11:52 +0800
X-QQ-mid: xmsmtpt1797829912ty4lx5lju
Message-ID: <tencent_33D0154E10450E94AF4C884E060EA77E020A@qq.com>
X-QQ-XMAILINFO: NbMFKUot/sZv8+qE+jAvgVRMN8H8WO5yT5QmDCDOgsH6BYphsIR+AHRRM1mAAB
	 hdEaXMQnpURiglCawK3lQyYdyF0a3xCVQ7dSGe2OZwks3BlfIz+bfMSbU5FDqeh0iZSfMd8IFul9
	 +6RfYoJO0X4N1AjJVeV93nSUnZflA0vmwa+YM/ghPpcAYcHQxG8UYFe+6wBUmLmh/KljBZaBYMFU
	 DEn3IQ3UeoFicEi65TL7CtBbqCfAYvNt3gcpxu9tv9DPOPNoHLGURGtwYZkQ2sC8ONzBKxT0MlsE
	 tmTFT05olDzho/VCQMFgym/h6/8Aa5G2b7E+81IJQKduND2u4G0obQmm7FAsQjLn2sFOpFLUnPhw
	 ymfJfv4rRrNCOXuNIBvRhhOd3QgOyKIH/4lsPmsoUgT2Vqdwq3Kbd2/u0V1WUdwkBEgSlgTBzqAz
	 yPyeKbb4yIcdhI4HteXK5Xmj3YsdY2gQjFamPEiuh6gP2/udbJ1MjbBkOJ4/9VF7MNrNjN+NtKQq
	 SR/PYZSBSIX9qaZ+7+D1jquDqHA6ojeEFT8feSjv1FDaf4ZlRa2IdeJiEK7XxOx3hRo6D01SJ2YY
	 VRFjtFC0McRhaOnZPdA3Ndbc8XutASeUTnFdWpsbllMv+MC+XJ225iuP3xkIZdafZc76j9DyLd4X
	 hWgl2JYnn6AOxrdfpFMGRfst2i2u9MKDGmAVjVcwiV51/SlpY9A2Zk5qavNKJC0mMKGasFCzGr7G
	 x5gnPHfAgvRux+tlwds+u3Yv//KgoDw4cBV1/BDRLQlFqEkUoQpe3w++R8EmSEeuZZuge0bAfzgs
	 hUsrbK8OUYzb+IfwZiM+ycZVNuARCT2IaJn7bMoe+Q2OzPky4Lb1AQ2RBJHMwpoXDG68KtguNqaJ
	 k87mpxzTA5IIFe9FPKJMMOKJnoQDFJPulZ+cTZ9Xp/x1aYBebS4wCBD9YYtYPjJG42+e4IGGEkx+
	 amVrdPbJZaSPQXyZJKScsrm60/8OTGCW0ujWu1SCcsxiPpHwhwhkU9ZMZMg2UiOCb5Cj5YbQV7Yy
	 bbXq14LHdg7jQQfylZdHdWZFCwaWwjK1kK6O5jBpt3afJX0+6ZJ1rOuKgAkWr8hQEN7jPTue8aWP
	 PfNfLVOrrvzADVyVQ8zLv27Olgyg6DXJ3Y6rEal5o7nUndeyg=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: NanamiKite <nanami@yosoro.hk>
To: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>,
 Nuno =?utf-8?q?S=C3=A1?= <nuno.sa@analog.com>,
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siratul Islam <siratul.islam@linux.dev>,
 Uwe =?utf-8?q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>,
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: imu: Add driver for QST QMI8658C
Date: Mon, 21 Dec 2026 13:11:35 +0800
X-OQ-MSGID: <179782989514.59312.14732240796568806613@yosoro.hk>
In-Reply-To: <ayW4OmfHo2NAMdKc@ashevche-desk.local>
References: <20261218-qmi8658-v2-v3-0-9fa5c570c5ac@yosoro.hk>
 <20261218-qmi8658-v2-v3-2-9fa5c570c5ac@yosoro.hk>
 <ayW4OmfHo2NAMdKc@ashevche-desk.local>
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

On Sat, 19 Dec 2026 00:48:26 +0200, Andy Shevchenko wrote:
> > +#include <linux/bits.h>
>
> No need, it's guaranteed by bitops.h.

Will drop <linux/bits.h> in v4.

> > +#define   QMI8658C_STATUS0_DATA_READY	(QMI8658C_STATUS0_ADA |		\
> > +					 QMI8658C_STATUS0_GDA)
>
> Better to read and maintain when written as
>
> #define   QMI8658C_STATUS0_DATA_READY			\
> 	  (QMI8658C_STATUS0_ADA | QMI8658C_STATUS0_GDA)
>
> Also you have a specific indentation, is it deliberate?

Will reformat QMI8658C_STATUS0_DATA_READY that way in v4. Yes, the
indentation is deliberate to group register bitfields under each
register address, following Jonathan's suggestion on v2.

> > +static const struct regmap_config qmi8658c_regmap_config = {
> > +	.reg_bits = 8,
> > +	.val_bits = 8,
> > +	.max_register = QMI8658C_REG_RESET,
> > +	.rd_table = &qmi8658c_rd_table,
> > +	.wr_table = &qmi8658c_wr_table,
> > +	.precious_table = &qmi8658c_precious_table,
>
> No cache? Why?

v2 used REGCACHE_MAPLE, and I dropped it in v3 following Siratul's
review since this initial driver does not use regcache_sync() or
runtime PM. Active scale and ODR indices are kept in struct
qmi8658c_data and CTRL2/CTRL3 are always written as full bytes
without read-back; runtime reads only touch volatile data registers
and STATUS0 (CTRL1 is only accessed during init/teardown). Adding a
cache makes more sense when runtime PM is added later.

> > +					       ((seen |= status) &
> > +						QMI8658C_STATUS0_DATA_READY) ==
> > +					       QMI8658C_STATUS0_DATA_READY,
>
> This is hard to read. Better
>
> 	unsigned int mask = QMI8658C_STATUS0_DATA_READY;
> 	...
> 		ret = regmap_read_poll_timeout(map, QMI8658C_REG_STATUS0,
> 				status, ((seen |= status) & mask) == mask,
> 				QMI8658C_READY_POLL_US, QMI8658C_READY_TIMEOUT_US);

Agreed, will introduce the local mask variable in v4.

Thanks,
NanamiKite

