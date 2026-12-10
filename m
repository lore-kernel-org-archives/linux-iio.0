Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916235;
	b=h88exgZCvwwa2YGxkSwLPL6rRA/9KPiWZioOH79N204MVGDoE2B9q7+vU+blsXjN3GaP
	 kLDRA5tPMCbaRQ0Icat9PzzP6yHR/gDpUJ/JOvqF/Xntuv4cpd+ap16RdUGuvNz+nL5XT
	 pDCBUyE2jhiq0hJJ8PRbd2WUYa/9wghxZ9HrDXEvDz4FDE8koH9sft9kg6WQBSZGg+mcj
	 tVU6AduE3Zd156lw0kpFQWg7885sajiANDlaoErg5vjcmc+64+jqRxWoUPhWTCxfeV6eA
	 NtE4Sav+JFWDLH4vVYPElK0NPSF3P0T/lil7+k1bChhs7ZnZRYmMrM7EqklG2HGTZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916235;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 Organization;
	bh=g/5mWsFO9gPrraDHeOYMK8qs/fa1GiucGgm0FBB+fwY=;
	b=5eU7QYIcENRC9ETL4mQfM1q5gkeTyEE94PDv/6wIewVBSGf0Cn8lh5cDE79iWyTkqw+J
	 SFm18+SQBLSuVLtA2PR/ObZwln5T+0WqdxxnD/q5brnMAyRZNsPHPbpCOt3NFC3st/qnQ
	 LeRLA0g0fYvla7OdOV21LwwPsqPtDgOb6goP0rsHhFq8+NPDl43oqEdOvQ8qRXhY0SWvb
	 /40AToceIusLHp5R1MW4YCQB845rKBe7wlwqlVI5aDYAjIJXUcsI/fi9susBNy06fzFdE
	 FtKru0ZBsrR9jaY7NAvBGAhuquP61CpUSDUhbxC8xHSbvcMhUATWd6h36gCCamshAnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jHocLSvz;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3FC0606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:23:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3FC0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jHocLSvz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796916235; x=1828452235;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:content-transfer-encoding:in-reply-to;
  bh=g/5mWsFO9gPrraDHeOYMK8qs/fa1GiucGgm0FBB+fwY=;
  b=jHocLSvz4XNPpcr9X5gxCfuHLCB9QfoSVhsm0HsgkiKdNiV4NM9MAZKH
   AdkddeiqyBlXwYzp70rU8kejdiQL/MZu7DqIdGJAVLU+DOU1U4ZV4E36S
   IhqGQ0Cpu0Nprqtd1yhElt+twW0jAGH2eSYAArSf85RSHwrXBTbhPTKPw
   KPNxT/f1pFsvPZtWNiSbtP4EvfKTOIKstBfjKAmzNolVW23BWualqQY98
   TjDVn2QJY0y+6oRjY6t8HMnh+avQomAkH+0yj2a2ZgCeY2aJbFA9h4zs1
   90hzBVXsuKUkoVvutaJrS5AYD4TzJunrypa09ElNXUFjisyjcjn2CM9Ug
   Q==;
X-CSE-ConnectionGUID: iaVnUefzRfy8HvAQ98+aZA==
X-CSE-MsgGUID: qKsPw1UfRZGJN53dZIePUA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5792393"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5792393"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:23:54 -0800
X-CSE-ConnectionGUID: wGm8T5gnRHm7jdeiLLQovg==
X-CSE-MsgGUID: xwuJHpsDSWKgPN6hm9CDBw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="16212243"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.253])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 07:23:52 -0800
Date: Thu, 10 Dec 2026 17:23:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Oscar Alejandro =?iso-8859-1?Q?S=E1nchez?= Lucero <aleszlucero@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v2 0/4] iio: potentiometer: max5481: Fix concurrency and
 firmware match handling
Message-ID: <axrEBt6ufkBt_jjJ@ashevche-desk.local>
References: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261210-b4-max5481-cleanups-v2-0-a36d00cadf7a@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Thu, Dec 10, 2026 at 07:37:12AM +0000, Oscar Alejandro Sánchez Lucero wrote:
> This series fixes a DMA buffer race, guards against a NULL spi_device_id
> lookup when instantiated via firmware nodes, and cleans up header includes
> in the MAX5481 driver.
>  
> Changes were found with code inspection and compile-tested with W=1 on
> x86_64 (no physical hardware available for runtime testing).

It seems you lost all of the tags given. Why?

-- 
With Best Regards,
Andy Shevchenko


