Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.18.227.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797475076;
	b=1tCZLbFWGNuvTcnS0ochveiChft5JN/5f5OGq9QGlayzlwWnmdZg6jdLoOEQ9ShJcUv9
	 B+f1mQOWxrOJ1B4dFzg5e8Mv3U5PVl5NZyiOkCN71ekQ0skW/rpPxSt+99g7mKmbyK7yM
	 VT/SIw0/AVL/EAbLpxYgO1gU2RGjmGKDAlndt18q5iVJCp8mSmw30KfqwC8eqXLA3JZm0
	 ra5+li9t9CpWcsPGGWwHy+sGM/iXOHJcIm7bX4086eHpnZLln//1LjDiLepD08jlvBCVe
	 a0NV5UPI55NXF1epSYFupJrJywD5wrC5FuFQkFHtSyg1g2HX6eMzcxF09ApBqpTaZkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797475076;
	h=DMARC-Filter:DKIM-Signature:To:Date:Content-Language:
	 X-Lms-Return-Path:Cc:From:Message-Id:Mime-Version:User-Agent:
	 Content-Transfer-Encoding:Content-Type:Subject:Received:References:
	 X-Original-From:In-Reply-To;
	bh=eZYkoxMAuDs0ws9mS9Y9xLuxjFA0Fs4njjGZXxwC9yg=;
	b=MnVjweaqo04wEwpaWx8Zn36z14eye9i4TCveKp6Lm6sjuhpvnoQCvtho4qto5qCdsGk9
	 pHUIXJBHtUlqPwIcDvRrikuVO/sxOu6NS3Cnp89S1ehg/jRh7Kt2328YRbSyYuneoWfjZ
	 BarWP76eaDzbgaovsvVZS95nmp7gtJSDVT3XRb9rKW2ozkcrNxdqMyjlV3trpJXdo9/zN
	 rOZSDnL8hOp7bTxVmYHz2RwZ8iWj0dG685VQ3NY3vScZcRpfpSpuuVPVtSZvmh1eIRnKR
	 Ns9c+bNXv5RrNzKK+jND687AZr0RGMcX8rN/JPNcJNkJ3sjTsqCdmwmwMP7ApDpTX7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hexin.host;
	spf=pass smtp.mailfrom=hexin.host;
	dkim=pass header.d=hexin-host.20200927.dkim.feishu.cn header.i=@hexin-host.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=AX5v7mVG;
	arc=none smtp.remote-ip=71.18.227.4
Received: from sg-2-4.ptr.blmpb.com (sg-2-4.ptr.blmpb.com [71.18.227.4])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B8C606A31D
	for <linux-iio@vger.kernel.org>; Thu, 17 Dec 2026 02:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80B8C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hexin.host
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hexin.host
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hexin-host.20200927.dkim.feishu.cn header.i=@hexin-host.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=AX5v7mVG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=hexin-host.20200927.dkim.feishu.cn; t=1797475062;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=eZYkoxMAuDs0ws9mS9Y9xLuxjFA0Fs4njjGZXxwC9yg=;
 b=AX5v7mVG4RrjGYj+D7Hv0aJUKtSxpAgB1bVuJB5HkasCXnEeKNKdK/EfL3OWgkpfWDFFbj
 iBVQj+ak3P9ggR6UJ9m6FJ+tOFzPtjJVb1/BDbxaJ4Muf0cNPh/dPXYybxwfuhcnObdDpx
 SQjvyFFEeFSBvm3fvEBBvFY3JFmwyUC4wkRicWpIGyhhphTzYiTaspGywEyIr5DKJ/7VGI
 lsXmqmrwXUhAvZU9zMNnnNHe7N3ORRv4E+0yYaKbX+xWLCyNfuAUXa9sS8eeG1LtXhRoqL
 owEntLRCv85kiTpYtowFT08XpMIP9S2w3SWO3GDoaH9ExHdlnB0o9Mi7y0TBdw==
To: "Andy Shevchenko" <andriy.shevchenko@intel.com>
Date: Thu, 17 Dec 2026 10:37:38 +0800
Content-Language: en-US
X-Lms-Return-Path: <lba+26b234af4+29e4e1+vger.kernel.org+hexin@hexin.host>
Cc: "Siratul Islam" <siratul.islam@linux.dev>, 
	"Jonathan Cameron" <jic23@kernel.org>, 
	"David Lechner" <dlechner@baylibre.com>, 
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
	"Andy Shevchenko" <andy@kernel.org>, <linux-iio@vger.kernel.org>
From: "He Xin" <hexin@hexin.host>
Message-Id: <760159ec-b808-400d-ab87-70a22a6ea7a7@hexin.host>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Transfer-Encoding: 7bit
Content-Type: text/plain; charset=UTF-8
Subject: Re: [PATCH RFC 0/4] iio: add mount matrix helpers to core
Received: from [192.168.1.58] ([124.64.236.63]) by smtp.feishu.cn with ESMTPS; Thu, 17 Dec 2026 10:37:39 +0800
References: <20261216-rfc-iio-core-mount-matrix-v1-0-6401b319bd8e@linux.dev> <ayHptuaj_4fey7r-@ashevche-desk.local> <921f1dee-0575-431b-abb3-72ba271870c5@hexin.host> <ayK4RJMUpHk2GVBv@ashevche-desk.local>
X-Original-From: He Xin <hexin@hexin.host>
In-Reply-To: <ayK4RJMUpHk2GVBv@ashevche-desk.local>

Hi Andy,

> But isn't it what current state of affairs does? Or do you mean that
> IIO core should do that?

Right, st_lsm6dsx already reads the matrix once per chip and shares
hw->orientation across its IIO devices. I'd keep that in the driver.

I'd only factor the firmware lookup out of Siratul's
iio_register_mount_matrix_from_fw() into a helper that fills a
caller-supplied struct iio_mount_matrix. That way st_lsm6dsx could
reuse the ACPI lookup and the fallback to the "mount-matrix" property
without registering a separate matrix for each IIO device.

Thanks,
He Xin
