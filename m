Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.18.227.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420008;
	b=O76Ar2YaGFAgN4Ze93cIZde1TfwMb9w6VI0LV4i7Vke/+SviCX6PgK9C0iLQtLfTU+4j
	 Xr8kw7ixiY91w4cfP2sgGoeFRGs3wAsC6nNMM5SeN9dxZDFwtYO13dkXx1zdACV+a3Xit
	 Rs1ol7JSs5tSvRxwL+zWEo/3W77BY3vXAZIBpNBB86o6OOPoPhcARkbReF2cIJdy3yWli
	 J2Flk0+Umv0LstoXqVHeMFL/+xiboq7d6nhyFmvnJ5BnPSaOK4UZyin+Dy97AATuz3Zvf
	 liLJDsf2YGiW4go0GHdUG4z+omsumE+Q3Wgi2HURzgeiKMGoS6yRCzJlRUreJdK+xCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420008;
	h=DMARC-Filter:DKIM-Signature:X-Original-From:In-Reply-To:
	 Content-Transfer-Encoding:To:Message-Id:Mime-Version:Content-Type:
	 Received:X-Lms-Return-Path:Subject:From:Date:References:
	 Content-Language:User-Agent:Cc;
	bh=1h5Tgy/M7fbYyjsbkQfOJV27K6lUy2hgQQp18iDA5AA=;
	b=gdVd7/0lZNNF+WFV41W6RZ2+IeM4l3k2MdxiB+CwGjlOlzWiKpHXTnTKAKd95llf3ZNb
	 NPM+ojaYXx2iC8nvTGDKvEEjERQKmT1tfhvXfoWjbD/ndcrKgWO55CtpsSjZJTke+A2gE
	 w6Z4YNONlfEH3DOB4gJ0t2A+mkrFhHrQwDU5T1HoQVMATp21i1ow2dIuW3orUYVaW81IV
	 l2837xn3+QLzm5bdRetk4YqzcocGspKZraZ3p+lsdQojBHBGg1KyKfQ8SXGib55tOt97f
	 2Iqa8G/hUgFeW9ftr3r9x8gbgYgmwWxd3TEBb+Ua9vAWEn0g628IYAHl0w4NQkX7rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	dkim=pass header.d=hexin-host.20200927.dkim.feishu.cn header.i=@hexin-host.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=1PohRr61;
	arc=none smtp.remote-ip=71.18.227.3
Received: from sg-2-3.ptr.blmpb.com (sg-2-3.ptr.blmpb.com [71.18.227.3])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E29A606A31D
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 11:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E29A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hexin-host.20200927.dkim.feishu.cn header.i=@hexin-host.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=1PohRr61
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=hexin-host.20200927.dkim.feishu.cn; t=1797419992;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=1h5Tgy/M7fbYyjsbkQfOJV27K6lUy2hgQQp18iDA5AA=;
 b=1PohRr61MNbFjIqgYTiMlIDM1V1/Wk45/rD3Lbz391cnWbrwHIzENkbwIQt3kZ4rJrjmke
 F/9iZlLzWCOrJgA+zkOsW2oo6Ddouxe06wxkzQTeo5PdQ4Mo1jO1BfzNIc0y0M4h7/j+91
 0G4URl6EQOlZQmohtZfO2R9YbEooryC2w/e/DKfhCgZBMsvIX4fyYu8al0Xhr5h4EREVbB
 Ec25Wh/mUchBERuSJ1tgAUVp4/PRZkvRoRPH7TdGD0gGf8JB3yoZGhmyyXUQmCS/wIpgfS
 FNMpY7zWQlXYfYjUv8ClCnBG25zLP7kMd4IBMhRMNT/nt/UtsGEf7AIzeN5rAw==
X-Original-From: He Xin <hexin@hexin.host>
In-Reply-To: <ayHptuaj_4fey7r-@ashevche-desk.local>
Content-Transfer-Encoding: 7bit
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>, 
	"Siratul Islam" <siratul.islam@linux.dev>
Message-Id: <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Received: from [192.168.1.58] ([124.64.236.63]) by smtp.feishu.cn with ESMTPS; Wed, 16 Dec 2026 19:19:49 +0800
X-Lms-Return-Path: <lba+26b2273d6+c52c9e+vger.kernel.org+hexin@hexin.host>
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
From: "He Xin" <hexin@hexin.host>
Date: Wed, 16 Dec 2026 19:19:33 +0800
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev> <ayHptuaj_4fey7r-@ashevche-desk.local>
Content-Language: en-US
User-Agent: Mozilla Thunderbird
Cc: "Jonathan Cameron" <jic23@kernel.org>, 
	"David Lechner" <dlechner@baylibre.com>, 
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
	"Andy Shevchenko" <andy@kernel.org>, <linux-iio@vger.kernel.org>

Hi Andy, Siratul,

> Yes, this is almost good. We need to think how to get rid of that
> ext_info (or minimise it to some boolean flag) to get better approach.

In a separate QEMU prototype I tried a channel flag and had the core
create just the sysfs attribute. On a synthetic device the name, mode
and contents of in_accel_mount_matrix were unchanged, but
iio_read_channel_ext_info(chan, "mount_matrix", buf) returned
-EINVAL instead of 28 bytes.

iio-mux and iio-rescale copy the source channel's ext_info array.
If we use a flag, could the core populate an ext_info entry at
registration and preserve the driver's sharing mode? In my prototype,
keeping IIO_MOUNT_MATRIX() with a common getter preserved both sysfs
and consumer reads for all four sharing modes.

One case for a separate firmware reader [1] is st_lsm6dsx. It reads
one matrix per chip before registering several IIO devices. Would it
make sense to factor the lookup out of the registration helper so
that driver can keep a single firmware read and its shared storage?

[1] https://lore.kernel.org/r/axfCttxe1PJyTLWr@ashevche-desk.local/

Thanks,
He Xin
