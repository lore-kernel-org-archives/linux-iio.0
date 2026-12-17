Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.18.227.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797476481;
	b=fwJdHur3UobJIjQJli32S8cHkP6NqHr8qzd6APhNo0cHfvxPpt25Z7czR6y/NIh/KJ8P
	 Lc856fb4u+4lEbwyQfj/KMbCytQ2kqVouVKjzefh3+KobfFCWmrRT4/tj0jfoWSkyt0ly
	 XmZA9g9sLETWG4J1L5DeutpaYTsM5ZejFokbLkxQAv61/jG7N+zn7t8xlcOpQA0q8ftOk
	 Z9v2z4HYQoFulRaR0NqC0iVOdfnfp3M9UnjjnhLynmM5ksz/WT5y6QpJz53oKkAlsOjIV
	 22RXR/0EiVz8tMPk3bUfpaGgw1na0RAueLAP9jPDT76kSyvfiYqj2xxj2Y+nPpWeoiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797476481;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Cc:From:Date:
	 Message-Id:Mime-Version:To:Subject:Content-Language:User-Agent:
	 Received:Content-Type:In-Reply-To:References:X-Original-From:
	 Content-Transfer-Encoding;
	bh=oDU3zjOHBSEvQ+eMiACHDgZvCHcAOXuTrBEghOEu1tA=;
	b=y0tEkA1uGrjp//HHWNpGu+pRXSxOGnAOlsu1ketpJpfExgl9mZBIQXoJ4lk2SoMo1PCo
	 k5tTLMozMk1nVE/2XUK+6hbZbR2i1DVZSE5um+ivFgtUt6OLMfxY82pwAAApzZFKF8wBT
	 jZbRTaCZPaxCkrqJzLFEYSETCV9QuoXecekYiyiBSHnnJSr2oRfs9rSflM6KLVeY84HYM
	 DyaBd/naYACZ1DOEesY9MsL0jiHRLpYJRR8E6s7U3JLrMnUpkfWQ7VKAp+Xz+IG3Rwp1P
	 ualWgQ2Nug63a7c2MtrzDTQXQ6/TIOOqkyp/GDySAU3rAIjofNBeXjQDbm0/t3csJLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	dkim=pass header.d=hexin-host.20200927.dkim.feishu.cn header.i=@hexin-host.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=2SVYQouv;
	arc=none smtp.remote-ip=71.18.227.1
Received: from sg-2-1.ptr.blmpb.com (sg-2-1.ptr.blmpb.com [71.18.227.1])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1CF1606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 03:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1CF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hexin-host.20200927.dkim.feishu.cn header.i=@hexin-host.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=2SVYQouv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=hexin-host.20200927.dkim.feishu.cn; t=1797476465;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=oDU3zjOHBSEvQ+eMiACHDgZvCHcAOXuTrBEghOEu1tA=;
 b=2SVYQouvFn2/Hk9fl0P5CMOydE0o7FJBkULlAc7NJlFrnmRbF5CCMr4KDbyp18tpKgehvW
 SWfBoQRo1bISCTU/YTANRoezF9SXCcDBtbu5en8Y6PhkAr4B1+PHFKsDYb7P5OQpYZh4Na
 C/Sf6ZAOrmRdtGNDIvBt1f1gnCqFzyptO8tXRg6M/7d/tlfVYNk1fzD/+jCm3xs6dYdBPX
 4koN3Ia/Dgj8zeHA+LMdyoFYVhC/QDMHqD+Bh9dDMoGfzAUe55HOs2TBl5yLzMTFISkZVp
 RGxTZobQ2WZnCPYzpZ8pUwLbIyV8kjWnNzGiRjtJ9l6BU8qfOkEHiAE+taZ7XQ==
X-Lms-Return-Path: <lba+26b23506f+29b93a+vger.kernel.org+hexin@hexin.host>
Cc: "Jonathan Cameron" <jic23@kernel.org>, 
	"David Lechner" <dlechner@baylibre.com>, 
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
	"Andy Shevchenko" <andy@kernel.org>, <linux-iio@vger.kernel.org>
From: "He Xin" <hexin@hexin.host>
Date: Thu, 17 Dec 2026 11:01:00 +0800
Message-Id: <53055bc9-03e0-46f1-ade6-f26ab6f98fce@hexin.host>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
To: "Siratul Islam" <siratul.islam@linux.dev>, 
	"Andy Shevchenko" <andriy.shevchenko@intel.com>
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Content-Language: en-US
User-Agent: Mozilla Thunderbird
Received: from [192.168.1.58] ([124.64.236.63]) by smtp.feishu.cn with ESMTPS; Thu, 17 Dec 2026 11:01:01 +0800
Content-Type: text/plain; charset=UTF-8
In-Reply-To: <7b83a19a0b5d403c413df47e2f1b2e2398e9650c@linux.dev>
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev> <ayHptuaj_4fey7r-@ashevche-desk.local> <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host> <7b83a19a0b5d403c413df47e2f1b2e2398e9650c@linux.dev>
X-Original-From: He Xin <hexin@hexin.host>
Content-Transfer-Encoding: 7bit

Hi Siratul,

> We are not breaking userspace,
> as far as I can tell (or are we?)

I didn't see a change to the provider's sysfs files. I agree that
-EINVAL is expected in my flag prototype once the entry is gone
from ext_info. That wasn't a failure in your RFC.

> I'm not sure we really need to cover every possible case.

Agreed. After your series, kxcjk-1013, mxc4005, bmi323 and st_lsm6dsx
still try ROTM before the property. A separate reader would let them
share just the lookup. In particular, st_lsm6dsx could keep reading
one matrix per chip and sharing it across its IIO devices.


Thanks,
He Xin
