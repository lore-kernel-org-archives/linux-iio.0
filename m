Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850719;
	b=NsRkkjl6y4Jxya5+54sUIHxcD0sTYnFXJXotKFgtb91TNQ4EQ9koVvYmqhyfEqzLjMz/
	 I9K7MVc/zqjmh/LrtuPr+EeGXiiW6MsFVmXnJFaLkF+s6inhoyc+ppfB5itSwzcux5h4u
	 FZVpl0YGVCKIawcy07/ExJQAN87SuRNWyU+4BFcKhhmppcyIvrFsMD2TpxOoma8i13OxZ
	 0VlLyut5dK+fg42hepU3C68j5ht0VbguMB5n04JKunVqQGIiYIcDIf3YML/4tk7VuB2Vf
	 en0yJ+U4ScojCidm4KAIvw9vuapRCCuUDupOYVyB3TKH+lsxX6xbd7tTNjGAjFc48EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=FUGqBlPwuTEFgTfdyknzI35rsIVQAPd6EISzshEUFPg=;
	b=tHBMpv12kcgaSSKAvVuDjKEQvhvWl6KSXMuqxzi0RqT6V5vBR054//SA/uEdRrNhGT9e
	 1ZttVCpxpBSwxKhN1bo4dYdjHN6QBHCoHmuXPUkZPLZ8U2doJ+/dd5C8ZaQRB+WwMLaIG
	 66xMGN3v2/aCHrDDN9+euWykbvS3DQX9UuaSabcdioMuASYnrHLyefVA6ovo4f4BFvvDb
	 NfW7Llpxu7U55czcBCRTsVnemKsjpnQ9d+1AccIYoXKcjE/FBheApj3sDOYtvgBfGOm4o
	 pPzBGB3dQQBzKQ/aH2xENqeXRHz5zigDe6wyR05fcziMshgIQNvCKioc5PR3YAZo8cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TnIgy7eU;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53DEE606A31A;
	Mon, 21 Dec 2026 10:58:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53DEE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TnIgy7eU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797850720; x=1829386720;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=AI75ayfVlwP8hzO0Yae4779gEtXW3SEkHlcrJRF58IY=;
  b=TnIgy7eUyfYRSyj6j+DGt3Vs4LOaF7XU1FJu7dxCbFvLLel3nb1QxOVi
   r7Ho2tk8q494DcabHtb3XtKuVjaEPuwBs6zbBTVjP4uu0voFwKalOq9Ju
   ySeB3JY1VfghDBUDGDCMbZ4Jn2zpaUgNIixjnCGH3X9zq00spVl0WMOQd
   SAwiqoRzLF6HiENjk4vRalFNYshmE9Vsr4GqU8cPxK/nRNon3iLbLSA0O
   JpYYXo05Z9lk/Fo+je4AvPk3B9l4YWRTp7ggWRwqZhgFaxVnEi2xqyhtF
   losc/oyLA53ZbX02b1PV+lw2w6JGIrRb90iQWujWjjtaoCDKHfkC4oq/o
   Q==;
X-CSE-ConnectionGUID: jZimVw2GRnqD3lNui0Hm/Q==
X-CSE-MsgGUID: O0Ym1AUCQd+CfuBpCHNs3w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="213163"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="213163"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:58:39 -0800
X-CSE-ConnectionGUID: JW8BsgKrQ3+c02ueitbuIg==
X-CSE-MsgGUID: nh4zXIGvQiSzYG74L+y60g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18791169"
Received: from ijarvine-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.149])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 02:58:34 -0800
Date: Mon, 21 Dec 2026 12:58:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Akhilesh Patil <akhilesh.patil@linux.dev>
Cc: jic23@kernel.org, andy@kernel.org, krzk+dt@kernel.org, robh@kernel.org,
	dlechner@baylibre.com, nuno.sa@analog.com, conor+dt@kernel.org,
	joshua.crofts1@gmail.com, siratul.islam@linux.dev,
	maxwell@maxwelld.cc, u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, akhileshpatilvnit@gmail.com,
	akhilesh@ee.iitb.ac.in
Subject: Re: [PATCH v4 2/2] iio: chemical: acd10: Add driver for ACD10 CO2
 sensor
Message-ID: <aykGWDlBXrHlcKRV@ashevche-desk.local>
References: <cover.1797475662.git.akhilesh.patil@linux.dev>
 <5f4aba345d31d288ca2ac26354c3cb0e228a4908.1797475662.git.akhilesh.patil@linux.dev>
 <ayQMoO_tAeqsy_HG@ashevche-desk.local>
 <20261221042824.GA2684239@u5ce4748bae3b54.ant.amazon.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221042824.GA2684239@u5ce4748bae3b54.ant.amazon.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 04:28:24AM +0000, Akhilesh Patil wrote:
> On Thu, Dec 17, 2026 at 06:24:00PM +0200, Andy Shevchenko wrote:
> > On Thu, Dec 17, 2026 at 04:30:18AM +0000, Akhilesh Patil wrote:

...

> > > +CONTEXT_ANALYSIS_acd10.o := y
> > 
> > Why?
> 
> Well, this comes from Jonathan's review comment on v1:
> https://lore.kernel.org/linux-iio/20261122192823.6a3430e6@jic23-hlaptop/
> Where he had suggested to add __must_hold() markings.
> 
> Wihout this LLVM does not do context analysis on the driver at compile 
> time.

Okay, so somewhere in between this misses the fact that context analysis is
enabled for the entire IIO subsystem. So, why do you need a specific entry
for your driver? What does it give?

...

> I have posted v5 with these comments addressed.

You should wait for the response from me to settle down the above first.
Do not rush!

-- 
With Best Regards,
Andy Shevchenko


