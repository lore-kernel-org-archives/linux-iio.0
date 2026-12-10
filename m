Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916116;
	b=JBRBVsvXmCJAT7WnrGQBW9s6CXZsYvfcQvUaFkmBW4oaOlnkJrYAI2yMhG4DTiONXAoK
	 FWsfMTdrLjW+TYW5zqvKNJWJEJJvjZ0l5kbN8Ox5QsKC3sQY92pSysEMoEcYDS4bXCd/a
	 dMN6BNAsrXLnwYZB298j2EH7NtupRdryWzGF2oxGU0+jfFYCUCA9+orB+gU5O7VV+TcYP
	 DpEYBymsY/rZA2X0IoB7rWGqXnZwqL4ucqR9Omyc6hK4bV/iRlt0oJ8nhKG+YUmNz3EyG
	 oXEgRn+bjgGmXYOSVvog6OqpnoPXFakJYwWbfDF+PhnpX1b27NU8/uhUIOelFvs5SwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916116;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=N5rfJh7PBeEgTdhd/XrOW/gPAQ8zwWWIi+sEAPUv9mw=;
	b=r4pXW2bRvi0rCWehVNXqyCospbgS9i6yqm6p0+aMv+aUZofDqXlVNjWGO2MISfINYoea
	 7J7+cbQmpk6rw/dr2t3JI2bkwLfd094NN67PI6RpwbDMzuZeaBe9eVZNR6x23EEDZF660
	 YjhA31H/yrI4WQ8jb2bjTS9QnhvnSN3x6PH88VmFh+pWuiIBhDim8Znq1jBhnJirZ/4s3
	 0jKReBo1oMXFC/susoFJBbQbS2KtUdUDPYcImTBbkJnvdaMgwL71wtS2L0PD2palzlTJ+
	 jxDIpt5n4D3k3Qu0BT4XeyrrNuwmo2Xt+T0Zk8LXkdHrmaAWkozgGcoX1tIAgfI1FPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Zc/Gsbzx";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99611606A31A;
	Thu, 10 Dec 2026 15:21:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99611606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zc/Gsbzx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796916116; x=1828452116;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=N5rfJh7PBeEgTdhd/XrOW/gPAQ8zwWWIi+sEAPUv9mw=;
  b=Zc/GsbzxGd7CdPnk/zhmPW/wCBLGhlc+08N7VRUo1Asr4ANnHLV1inGl
   rmwXm8iFNORT8ktBIiuRckjTIFcYp9SISy3XqQIcxqjuo1PwlRzFqea7+
   u0MO4ePRgYhgCbgpeQEaVTyegYQtwwdhXAyX9psxHDd35fLGSSeNkpGXY
   oGGkBOWSunbshbVx7HujslOwHr8a8jiSXR671J5MAOfvaY4gZkTxawUlO
   For6/cq1TGjGq+inphEsTdOxssKKubOYeBbcKKZjJxHxPAy/E9M/pW5jj
   WHy25n6QcXmy+wbX/Ww82xOh5tM3kzxSN9CtQdk4gmG89d8MKBXfrHxua
   Q==;
X-CSE-ConnectionGUID: iNKSTliYRm6ZP5Q1t1VsTw==
X-CSE-MsgGUID: yN6sZ/6VRK+y5a1dPUiHsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5766331"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5766331"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:21:48 -0800
X-CSE-ConnectionGUID: wV7x7A0NQ8W53DLq6DWtqQ==
X-CSE-MsgGUID: JecWtXQuS3e8dCKiCVvXTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15732585"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:21:44 -0800
Date: Thu, 10 Dec 2026 17:21:42 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Petr =?utf-8?Q?=C5=A0tetiar?= <ynezz@true.cz>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	Petr =?utf-8?Q?=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: Re: [PATCH v2 0/2] iio: pressure: add InvenSense ICP-20100 driver
Message-ID: <axrDhpzOCwn7SSZg@ashevche-desk.local>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210082543.654036-1-ynezz@true.cz>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 09:25:41AM +0100, Petr Štetiar wrote:
> 
> This series adds Device Tree bindings and an IIO driver for the TDK
> InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.
> 
> The driver exposes direct single-shot pressure and temperature reads
> (raw, scale, and offset) using forced Mode 4 conversions.
> 
> Tested on a MikroE MIKROE-5153 (Pressure 20 Click, Rev B) against
> jic23/iio testing with KASAN, lockdep, and UBSAN enabled, as well as on
> a MaxLinear MXL25641-HDK-6 (OSPv2) board (Linux 5.15 backport with
> Device Tree). The Rev A OTP boot path was exercised via out-of-tree
> KUnit tests rather than Rev A silicon.

Why a brand new driver?

-- 
With Best Regards,
Andy Shevchenko


