Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054678;
	b=XNmzBMdTRVZED5NrMw8i1DIrDu7vV94RVi1ago1mat+0QL2MaeG4F+6V6NUnOXwe8PlS
	 X2N/F4lryqpzWh+wpRdm7SQadt418PavNflcLJt9fj4Eil1hp8osKqLHj3wLPQaX870Oj
	 /5TDpQ0OoLbdvf0MeDADqsq8dCGZVOuZrD2Gv3AFBqDWlJugX8cueejFh8T8zOGU4fG+4
	 J9+BrbW1IPL+yLMOLH18yku9kIc4kje2k/O4EKyvN9kr2+E/LEzDRn5VY5zvRWa3Fpykl
	 X9L5xATTv0eVIVD6NxpKswtHAg+cBfPaImcFsudys7mctBLoxdOCG/gNNZKs+0kpnhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054678;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=KcKzVnz70p4P1A5puDuD1ROQz5Utf5Gd4ANiXs0QCXM=;
	b=QF+2mtPPvEBftJ1ru078g43vOvivk3Wym9ABGvT+ImBdZoP1qkgkr8FV13gPa13CtiBV
	 CnD3iizHbnhaZ7jUW7yjke3DdYK2+8Ek5fVxWsMdJh9z18IXwAF3ciWk3DOQjvjrCESDv
	 yxpouAl2QZFiGDhYHypMoIjtNoJ1A20kouZV/BeX93Jra6v5vA4QD51g5o+HcVfVRkF0w
	 enYMJglJr6/DjwhBiwOaq2qSJ/rCFoUya6b9ySUsg8GM0DYhN5QXXwd/vbdBNl3cKowCY
	 U72rGAaRPPHhC1nD/iCw5buQVz11/DymmrFR6pFlz8TG1hkdMo/ArVuREAh2Xtfg+fA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4Cp8w5N;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84B92606A31C;
	Mon, 30 Nov 2026 16:04:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84B92606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J4Cp8w5N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796054677; x=1827590677;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=KcKzVnz70p4P1A5puDuD1ROQz5Utf5Gd4ANiXs0QCXM=;
  b=J4Cp8w5NUp6WbF4OF0GJo5LI19TonexxivFPnhW9Nj3TO9/u0AbE4WfU
   QUyyOjqgoTsPLLJ5W94ELbZ/El1BaXoMc6WFIJDdbXQPVByjzHGkSuuZ0
   ZNMOwDYe5sCwvV8tamcV8PuCtg7FvKUsvfagkRZ49JK3wAniCDUHSvtBj
   uF34/UDhBEjzR13OuWmlCpUj9fmkiH2GAjt1aYGu13JKxc6yG0kh7jggl
   Ws6TfN0mUCH00lDtApZt+Jjymqs8+mrB0ThigN90kZRBfgKmePBKRCDB8
   3nFYza2f7Zrc1yxeJkiC2LbJ0ECuLaHIHgQO5r9nXib2CXMTOETXheQBW
   w==;
X-CSE-ConnectionGUID: 0YOMsnqoQzmqCd6CJi1FKw==
X-CSE-MsgGUID: JjyFUi2hRiaUjdWdmetDrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4743276"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4743276"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:04:37 -0800
X-CSE-ConnectionGUID: 0Y6/ya1RQZidXXTepRSW2w==
X-CSE-MsgGUID: 0B16iPhOSRuUYWL8TaLnKQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13479248"
Received: from abityuts-desk1.ger.corp.intel.com (HELO localhost) ([10.245.244.117])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:04:34 -0800
Date: Mon, 30 Nov 2026 18:04:32 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: "Nagavarapu, Dileep Kumar" <dnagavar@amd.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Michal Simek <michal.simek@amd.com>,
	Conall O'Griofa <conall.ogriofa@amd.com>, linux-iio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	git@amd.com, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>
Subject: Re: [PATCH v5 14/16] iio: adc: xilinx-xadc: Split driver into core
 and platform files
Message-ID: <aw2ekBzaSYsI7ZZW@ashevche-desk.local>
References: <20261110050201.1850399-1-dileepkumar.nagavarapu@amd.com>
 <20261110050201.1850399-15-dileepkumar.nagavarapu@amd.com>
 <avNGcpcemoeE3J7O@ashevche-desk.local>
 <42949fe9-b336-40e7-8a8e-43f6d24da9bc@amd.com>
 <awVzDqxuwsOjoFCi@ashevche-desk.local>
 <f7273b47-0835-4afb-9e45-ddf729f05b8e@amd.com>
 <awXDzR6tSPHh64SZ@ashevche-desk.local>
 <20261129000410.40db836b@jic23-hlaptop>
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
In-Reply-To: <20261129000410.40db836b@jic23-hlaptop>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Nov 29, 2026 at 12:04:10AM +0000, Jonathan Cameron wrote:
> On Tue, 24 Nov 2026 19:05:17 +0200
> Andy Shevchenko <andriy.shevchenko@intel.com> wrote:
> > On Tue, Nov 24, 2026 at 10:23:29PM +0530, Nagavarapu, Dileep Kumar wrote:
> > > On 11/24/2026 4:50 PM, Andy Shevchenko wrote:  
> > > > On Tue, Nov 24, 2026 at 04:33:59PM +0530, Nagavarapu, Dileep Kumar wrote:  
> > > > > On 11/10/2026 9:59 PM, Andy Shevchenko wrote:  

...

> > > > > If I remove the 10% similarity threshold from the command,  
> > > > 
> > > > 10% is way too low threshold!  
> > > 
> > > Is it OK to use `-M -C --histogram` (default thresholds) instead?  
> > 
> > Yes.
> 
> No.  This makes it very difficult to see what is actually moving.
> 
> I found the result to be near unreviewable in patch form. I want to
> see stuff disappear from one file and appear in another and -C destroys that.
> So please don't use -C. 

Hmm... My assumption was that -C with the default threshold in this case won't
show anything as copied.

-- 
With Best Regards,
Andy Shevchenko


