Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443372;
	b=tTfYpNrmmaGpQwZ84WMbb4ISSQL0UEh2WOuZjDsvjYKYX5ScyqOKrgJ2k/zpP98LmOSv
	 cI8lf/0A+T80hfcqqn/88tIBATbXzmLmC2WClY06BCXZrx5BmSLGVnA5HL9Tkv/dPlvhp
	 zD7GHZTFpalwR69wcwBaQwl/djzauOkD+8BXEqn1z0eVBt6j+nPneplLspkbEnF3RMyJk
	 2sfZ16p2pEQTYMhCmyAS1dTOCsnOD2wrFg/yBRj035VoLIp6GmrT0LKJobO+gkxfapWFS
	 pJyLnaFw9Ywgre5SmLgadie5S2l9P7BlmdK47lLUqf8PLTuOmZfpb2GFGAE5Le0MKMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443372;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=0kDXKXhz+5rEEBvIef3QjD244ubm2e2OtzrYwmPRPaw=;
	b=Q5yOTdzJIfnU6k/XktcAmTi9O2y/7FoKL/ru06r/SdKuiC7rVCr4wPlRfcdXO6DFjhBF
	 oAxCwvZsO6CCK6J7p8RvFbD8J0wtnWor2LhL9LSYxhsnFO4W3ZEy+KbfoXJT+v7sMVMmt
	 jPddF3GGw8d/zQWWw3q1EuKNrlEt1GBgsBIQ2WMWmS63rhHi/K1QAKNTCYuxl1N7ZO5L+
	 X7IEWFH9Q4q5xwSpBR1GYEDeCDTu3YJx6ownW7WEsoMW+5hd02j78oENGQfldvtfbreH4
	 TJCUz377jLYNJfYKjbhtOSMV9yH3otcbFDmjv5xjQwp3QPnXrztQRLweA04ied3lN0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="gT9/3GNu";
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F9F3606A320
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 17:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F9F3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gT9/3GNu
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797443372; x=1828979372;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=0kDXKXhz+5rEEBvIef3QjD244ubm2e2OtzrYwmPRPaw=;
  b=gT9/3GNu6vNbnO4a6snDqs+EhTK5G6dvwJrs+Tq4z+0ZvY4cEBN9/IPT
   yfzTl7qvDwKovxZGe7SQPH3X2VPn4CJmw9lKeQPwVmJo0yJTf3qdutcjr
   42P/+ZnkvQYSmAJHOdY2k2aLuAjSLzMgBZNJiSCF1FhWS0W2fKMxmQxxH
   IHhnQ1uidYlHdfb1qb4h4DlKmv70y3Lheg10gWDSZxTwSYRAWiDEsTwTm
   8PgUY53noreBgpB9vQaJ+1+U0wKobEoTfdqg7gzoVhZiKvJap3CWWSAyA
   Xg49eCi+5CyFTIfQ/xMIESJSxlKjmdLqHhU5PjM3XUB16zqvNdh8Am6Mj
   A==;
X-CSE-ConnectionGUID: OWovi8SgSxuTuzV3u6LdZA==
X-CSE-MsgGUID: ZhlJEZaXQEuZFZHnjQLHpg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6566596"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6566596"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:49:31 -0800
X-CSE-ConnectionGUID: yxYm4XfAQzqQEZgSS8j6Rw==
X-CSE-MsgGUID: 7ODjJ0hNQr2QhGXQ05xGwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17931699"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO localhost) ([10.245.245.4])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 09:49:29 -0800
Date: Wed, 16 Dec 2026 19:49:26 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Dylan Liu <pxyforeverlove1314@gmail.com>
Cc: Dan Carpenter <error27@gmail.com>, Jonathan Cameron <jic23@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Mike Frysinger <vapier@gentoo.org>,
	Sonic Zhang <sonic.zhang@analog.com>, linux@analog.com,
	linux-iio@vger.kernel.org, linux-staging@lists.linux.dev,
	nihil-sum <dylanliu050903@protonmail.com>
Subject: Re: [PATCH v1 2/2] staging: iio: adt7316: protect chip state and bus
 ops with mutex
Message-ID: <ayLPJnuMyPHPBy9e@ashevche-desk.local>
References: <20261216111122.166865-1-dylanliu050903@protonmail.com>
 <20261216111122.166865-3-dylanliu050903@protonmail.com>
 <ayKDdhCShSnVmU7_@stanley.mountain>
 <CAPwSWOUUNehZAPXksRuBLAhCeuS-1sLaTSO9T+heLhyzVx=BSg@mail.gmail.com>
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
In-Reply-To: <CAPwSWOUUNehZAPXksRuBLAhCeuS-1sLaTSO9T+heLhyzVx=BSg@mail.gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Wed, Dec 16, 2026 at 08:45:44PM +0800, Dylan Liu wrote:
> Thanks for your advice it's truly my silly noob fault.I should consider it
> twice before I decide to make any change to these serious codes.
> Do you think upgrade the current code with modern iio_chan_spec a work
> deserve a try?

I suggest you to buy some sensors that are not so expensive but have not much
changes for the last year or two and try to test and get them working first on
real HW.

-- 
With Best Regards,
Andy Shevchenko


