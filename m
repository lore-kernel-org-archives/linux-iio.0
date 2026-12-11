Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990613;
	b=DG/ZanvdFbyqzJT7D+pv086CIrW1d05sjiOBiq6BQMUMUA2QXfYAfFyFTLPeRhEdNQ6N
	 DgNx2SJ+aQDrkL5ckLSEsLbZw1eargsDzWTEsgKIL8xjr8RcTheYtGCvSQNodaP9TX8/A
	 aP0dBn7i0hLs6tjnl/y+eGm/EN1UuMKoGXdUE7UOejdq6++76y8A29wmoYd+MSlX3WHtj
	 x0iUtpIGNj/OKlEMnvubhq/TyQArnjGhX0h30cmQ83ndmb3ZnwSmntJbZ1CKPmVP3+H2Z
	 cz4BYHnKvzbC/T8ErsGGPQEz5Rj7YpHOFesA7u9NLorNsCFlAhnkcQsO9++W65vGBGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990613;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=E7t0nz/66OlvSxdBQ2srL8tnWJ9emXC/0UzO2O3uBkQ=;
	b=MMd+TR6PYeEAsBAB7AxDFNZTBTjpKOGcq1gathRA0EEewWhrjWbdvW/EJiwq/aCjyytg
	 Qb1mO9M8Wcf93y2Wbz2HQU7e4V+iUOrtVlh12EqXDnkUOCKlADL7OpCSJN1Fuk/5yP8DK
	 Mu//fo14SkqRUaSY+bSEvX+6uv0vZJ4xFIJiUwiZxgPY/dYUhZkkPBQr6N/Yp3uTqSCx8
	 wEYwAVvoqJZVJfe5wJekY1Tnt0wI4MLA98qoD9yqjqbF7MlBEQR6Pe4EWN9XaR27QtGqr
	 +xvfuF83F9liyJqg0Kj0wWJyFq67QJMKkVrMeB/FkRq57VjTJcgdzGlYLt78G836bAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GikgCXHb;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90148606A31A;
	Fri, 11 Dec 2026 12:03:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90148606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GikgCXHb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796990613; x=1828526613;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=E7t0nz/66OlvSxdBQ2srL8tnWJ9emXC/0UzO2O3uBkQ=;
  b=GikgCXHb7bVl7yieTijnIr+cA0c4U2ZQIIy5ft9Yb+iUSQDWpKPQTRo/
   7edvVNzlQi4VCQ2iKPnpZGITc43Ql+nvg36hgikhWPCzgiwmDpU9unB1o
   Av7FqX6IOL1K2EOTMA+FnC/1R3rDWNU2stOOmigb9uIBQT+udBW9KBf8/
   vi4jVQ6IfdADEJGz1u6PoB1ElrX4otHwNsz5stXgLBAzFBwMeJ9Zghydu
   bq/5XVxhGNH2ElmfdNKdcSGWW9snlRdKYsk8FVIyPoRyfj96F6A5sRVRD
   I/Vtjrq7jHzvsSutSKQE8rRLTsX39EyAFduYRqLUUMgBeqAzcBL2CJjuD
   Q==;
X-CSE-ConnectionGUID: j3ZMF9JTTna7sTha5HDrGQ==
X-CSE-MsgGUID: YamErVvcT2ukDdp6eclOxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5885380"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5885380"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:03:32 -0800
X-CSE-ConnectionGUID: s/DTgVnpS4WdrceIiYK5Wg==
X-CSE-MsgGUID: xumNPnqZT3yaeK/yaWYgAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15888000"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.222])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 04:03:29 -0800
Date: Fri, 11 Dec 2026 14:03:27 +0200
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
Message-ID: <axvmj3TJz_JsbM30@ashevche-desk.local>
References: <20261209165318.3819642-1-ynezz@true.cz>
 <20261210082543.654036-1-ynezz@true.cz>
 <axrDhpzOCwn7SSZg@ashevche-desk.local>
 <axrMrffh9KTJnG51@meh.true.cz>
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
In-Reply-To: <axrMrffh9KTJnG51@meh.true.cz>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 05:00:45PM +0100, Petr Štetiar wrote:
> On Thu, Dec 10, 2026 at 05:21:42PM +0200, Andy Shevchenko wrote:
> 
> > Why a brand new driver?
> 
> during the initial assessment I didn't find a suitable existing driver to
> extend. The closest one I looked at is ipc10100, but the two chips are quite
> different.
> 
> ICP-10100 uses 16-bit commands with CRC-8 over raw I2C and non-linear OTP
> compensation in software, whereas ICP-20100 is an 8-bit register-mapped part
> with on-chip compensation, linear 20-bit output, and a FIFO.
> 
> Combined driver would likely just share setup and registration, but they would
> still need separate initialization, measurement, conversion path, so I went
> with separate driver.
> 
> Did you have another driver in mind that I might have missed?

You missed the above summary in the cover letter, that's why I asked.
Please, make sure you keep it in next versions (if any).

-- 
With Best Regards,
Andy Shevchenko


