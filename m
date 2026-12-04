Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381597;
	b=TJbSzJdOrJwcFfcAJ795PNmdGZexYLe3IHedsjp0kxuODnQ4mHP51hcD3TAyd+g4MlPD
	 CsoKPkI5aa/O3L3KOYMAQ5Pz6RR5MRNFQcJ0HirWIf2BIRXk+NtPqmFy9CHNci/ibgEZW
	 NGuQlcaZGc0BYi2xadGL026GVgn931sOQPBkN4GSZY6GQoQIxECvmqYHcHiINk02KWP4G
	 3Ktlj6GkAU1+rVMSeEHUgDjcXg0VsjH1uP7jcuhGQeRzzwcc76OfGXInw5A6mD0b4wNn6
	 XEvYg598aRqjY2hy9hKjYcW76WHZROOP92LjSRdFSgm3pUlGIQOBO0he2iMWTOxa6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381597;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Cc:Subject:In-Reply-To:References:
	 User-Agent:Date:Message-ID:MIME-Version:Content-Type:X-Provags-ID:
	 X-Spam-Flag:UI-OutboundReport;
	bh=24vG8S/45qI1czCtj5FWCPb21ZlLd217pDoHQRDBIXM=;
	b=2ZMW9Ty2tY81FL8mLrEZhfG6rGohz9rPIfuFu5deo5AN3pczRLg/d5mW43AAgwZTLB6d
	 d77CNh4u31C1KQ9PNIoTxZNPOiPXqiOnxs+xWGs0AotTp9gGc5rtfzsG1UbfphmElhpY1
	 PgogcmBAII+Qbadir8wzdOtd1ghs2IFtVh6O+7ksM832ViA6KKw0xWMJmm5pcMXgu8F9u
	 goNTqcq3PBNSSj+Ovh92VJjkbRB440Vy67ZkBNacDmbUS5oCc8SxfOnSprx+hG0Vs20/o
	 +q9BkzQ7kWam8q4xeIrp6GMgi15xlagrqIrB1fTjj+DY02bSpo1gpaLvW/82B80j33g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=henneberg-systemdesign.com;
	spf=pass smtp.mailfrom=henneberg-systemdesign.com;
	dkim=pass header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=t8LKkiUW;
	arc=none smtp.remote-ip=212.227.17.10
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.17.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 396AD606A32D
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 10:53:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 396AD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=henneberg-systemdesign.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=henneberg-systemdesign.com header.i=jh@henneberg-systemdesign.com header.a=rsa-sha256 header.s=s1-ionos header.b=t8LKkiUW
DKIM2-Signature:  i=1; m=1; t=1796381588;
 mf=PGpoQGhlbm5lYmVyZy1zeXN0ZW1kZXNpZ24uY29tPg==;
 rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
 d=henneberg-systemdesign.com;
 s=s1-ionos:rsa-sha256:AvKFKY8nmS63CubmZVcWU1g7dWzq
   yZ0IRYr9JSlh6jxtQa+BElqluNMw7BVLT5RyRnZj4kzw/5cV5WYdXFWBlh/21gyJ18s8yiI39+9
   XiC8b0A7mue43utqcxKbpWAnauTofg11qO84S/VYQxMK2+kimoAzapjFMGHREdzrvO5cEIbfrdU
   5SEl4N9zA9+HjKDnvQpKRF+h+XnWXZuwwFXq0L59QxinvxXGgaocQQU4a/UHOGLOXmWsAQ07o2v
   ONJM54r5hEphuJlsRzg1M9nVtpfytyK1Xd/Wd/6fD6hGjyY7brlU3aMLmCL7F9BkWAuGQ3XH8sO
   cFBR4e/gqBKw1A==;
Message-Instance:  m=1;
 h=sha256:
   06N7Rn8/RfJ9LGcXAQgka+XmRfiJNlcpcLaJYrglogk=:
   Cp/pxJq7VmlM88lHKH81bsJALBaXpL6hCzXRJoavEpw=,
  sha512:
   v+x12nNP+i99A/bDsdQLTPMY7skGqkhfDFQjlWXAvsHJuGgVFAWngF6yvM6hj9dhoj2SLINPEbP5yWCo98BHng==:
   5A/bj3Qig+X1+KtF1eZIvHPWni7NJjwsaARcOUR2diOHQes5gRDEye9AzlG/LT2wS+kGngd1Z2t2Evh3J8UzlA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=henneberg-systemdesign.com; s=s1-ionos; t=1796381571;
	x=1796986371; i=jh@henneberg-systemdesign.com;
	bh=24vG8S/45qI1czCtj5FWCPb21ZlLd217pDoHQRDBIXM=;
	h=X-UI-Sender-Class:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=t8LKkiUWt6XID7EIrYb2I9TDPg6WzQMh/vS2Up5CVtt/wZO81pz/vVx89PX8V1qT
	 wbR/OvUlI16xfQ2/Gl8yFL7CFx0Pa3hskQWSzReMO+LHoy5KjAsQF93OHbVBOLX3Z
	 4zZ40hNOh4jXUb5iJgK8aWVDq9zgiQhbmTGQiTCqRfro4D6fRfIxMt0PTV54GMdHL
	 8WkyJhMmABvqnOBOenIiDa0NvDMbcZavvPVtBsWS42GEGVR0FOhLWLZGQFT6WHJnt
	 Xbd5viZDkqnWGcLH7vQeTFAuCyfQgSAzKAaZW4yTvQV/9VWxaoHnUBKv2xtzZtFih
	 LRdKuO3CyzqdpOW29A==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue107
 [213.165.67.113]) with ESMTPSA (Nemesis) id 1MMnru-1xsCmM3EH6-00VZYB; Fri, 04
 Dec 2026 11:52:50 +0100
From: Jochen Henneberg <jh@henneberg-systemdesign.com>
To: Arnav Kapoor <kapoorarnav43@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,  David Lechner
 <dlechner@baylibre.com>,  Nuno =?utf-8?Q?S=C3=A1?= <nuno.sa@analog.com>,
  Andy Shevchenko
 <andy@kernel.org>,  Philipp Zabel <p.zabel@pengutronix.de>,  Maoyi Xie
 <maoyixie.tju@gmail.com>,  Andrea Merello <andrea.merello@iit.it>,
  linux-iio@vger.kernel.org
Subject: Re: [PATCH v2] iio: imu: bno055: Fix reset pin operation
In-Reply-To: <20261204092525.690676-1-kapoorarnav43@gmail.com>
References: <20261204084844.141321-1-jh@henneberg-systemdesign.com>
	<20261204092525.690676-1-kapoorarnav43@gmail.com>
User-Agent: mu4e 1.14.4; emacs 31.1
Date: Fri, 04 Dec 2026 11:52:46 +0100
Message-ID: <87se0ds4g1.fsf@henneberg-systemdesign.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Provags-ID: V03:K1:2OYw1Z0UNcRGU5vSVndzXBTamqUO8e76IEDWng6dz0doc/ZkJYg
 d938y4npW8hMV8HxIUTy55zlwCfsrW1jLruaiO9JNHmTb817cGwCtwFYq9m82lbGFQrgXO2
 8vH676XbvfkCfQZSBnmnzZQ53YJGEkC33IBbvvuvBOvr2uAQCQTU72aaHQq4Y+Zp0VDvv8k
 CgAKrDYTI/NyFFUKOLMEA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:IJQYgNE6SUw=;+vAtNYJ1XR4xKcwA4wf7Q+dY+8N
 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

Thanks for the quick feedback,

> On Fri, Dec 04, 2026 at 09:48:43AM +0100, Jochen Henneberg wrote:
>> The reset input is low-active and this is how the dt bindings example
>> configures it. However, the driver code treats it as high-active
>> because the gpio functions set the logical state not the physical
>> state.
>>
>> Instead of using the gpio the driver now probes for a reset
>> controller.
>
> Thanks for the respin. The logic looks right to me now: reset-gpio
> requests the line asserted, probe deasserts it after 5-10 ms, and
> bno055_system_reset() asserts then deasserts. It applies to
> iio/testing, and checkpatch --strict and a W=1 build are clean.
>
> Some comments:
>
> - The DT still describes the line as reset-gpios, so it now only works
>   when CONFIG_RESET_GPIO is enabled (see my reply to your question on
>   v1). Please say that in the commit message. It would also help to
>   say why the driver switches to the reset API (Andy's request) rather
>   than only flipping the values.

Would it make sense to also leave a note in the bindings description
that the gpio is used by a reset controller? Because then it's obvious
that a reference to a reset controller would also work. Or maybe add
such an example to the bindings?

>
> - Fixes: and stable. The reset-gpio driver only exists since v6.9
>   (cee544a40e44), but the bno055 driver is in v6.1. If this goes to
>   6.1 or 6.6 stable as is, the reset is silently lost there. One option
>   is a 2-patch series: your v1 polarity fix with the Fixes: tag first,
>   then the conversion to the reset API without it. Jonathan may prefer
>   something else, though.

Will wait for further feedback then.

>
>> +#include <linux/reset.h>
>>  #include <linux/module.h>
>
> Please keep the includes sorted: this goes after linux/regmap.h.
>
>> +	else if (!priv->reset)
>> + dev_info(dev, "No reset controller, fallback to reset
>> register\n");
>> +	else
>> +		dev_info(dev, "Using reset controller\n");
>
> I'd drop these two messages (or make them dev_dbg()). The driver
> already warns when there is no usable reset method at all, and
> otherwise a successful probe shouldn't need to print anything.

I prepared the requested changes for the next version. I dropped the
messages, I wanted to remove them anyway, just used them to get an
explicit feedback during testing.

Regards
-Jochen
