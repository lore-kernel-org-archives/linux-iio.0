Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046136;
	b=g2zsaBeTrRMf23gzgZ+aDJhMd9ifq6t4FampBiUsstmNSqXrAz5Ncj6mJaUbueGX0mLi
	 3cI3nyJuqYLHTyGSpxh4Wenin+VMrLMOdfei+Q3QMpTRuhDdvwH+pKPjGWYVL1qyX07WV
	 ervdjD2fLFJ53FJgQK585xl2YCsIaAtKyq6vSz7D8QTKGcccE4PdKfJg+pWqTLZVV5FLk
	 9Wjc+0xXAu14nX+ZcFAETIlcpdPEQaH0TdGUYfbRY3C5lLeTOPdQ5EpCQMaktPhCnzYkJ
	 34am/hVSemhb0z02/OrtIHm4jaq0pXF5LveC/zlXhdC1rOVHYfXx/HMifhi6H8iJApA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046136;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=ffUC0J2L7W3RBgFCFVhczE6qyt38/sIk/HyVQ6KTK3U=;
	b=BBPWjHIXycT4oQ6Xjsy3L1dDHe1JhEwrdPJvF+bLEWK0CnWuRIM5a8vhHpP7ZNtAoema
	 e8n5N2VO8seiu/EHIzcnqpwDF+SoSSf7620pqjGXFjY5k0zj7XFDFzRzeo7JcFP6M6TX5
	 QkU6i3xQq5XfHdhOeLa3pL9qOJ0G2x5g/x/DKj6F/IScXi9QZabac6EJcA4iEeT6xe9dk
	 yNJRs16h1z5Ok5q8B4L//bNNJRKafnEu+qL1lXtVl7cD7ffKo/N8yvcnFCL49DDjC616F
	 IlGWmVEx1IBpdWYc1/3fxmvLtrdfTxCZoe56hI6gbjfj4Vxq7XyhIBkjh5bUE+jcNlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YoXzQBXP;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4154606A31A;
	Wed, 23 Dec 2026 17:15:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4154606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YoXzQBXP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798046136; x=1829582136;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ffUC0J2L7W3RBgFCFVhczE6qyt38/sIk/HyVQ6KTK3U=;
  b=YoXzQBXPsMqWAfe13yKnfFoFqO8C3U2E8ERXa1K6XemQFTO8NryAVqxF
   KxEhcCL4qtRTDgclpk5sqRyzppnccgV2HRItujZ2zeOH/fyorfuY1yL1e
   /zHWVG9InDg99hig7ZApK9Xfia5O2fnvMAmFOp7Ove1bCtJo94DAxaT4k
   OO+lktf8xdam91MMeSKTAvFjylZq9Z9iT0ifeIWxrKt71mwl53CDBMAn6
   uAHShi/A+HvpmrfWLEJoAY3LsybS2zIIW8+HH/+LYEJb9aXAlNKgo4gVo
   EiuuezpYBoz9Hx1DTDB7HndXvMihrkc9Hi188KK9xQtxRK46DSS+J2gpd
   g==;
X-CSE-ConnectionGUID: r8CeE552QOauvyJQXL0G7w==
X-CSE-MsgGUID: Ue4jLhT6Q7iOBBsJcr/lgg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7029014"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7029014"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 09:15:36 -0800
X-CSE-ConnectionGUID: Zahvs2VBQ42qndRasaSk3A==
X-CSE-MsgGUID: Slclkf0ZT8uMsoSMa0CMtw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="19499259"
Received: from zzombora-mobl1 (HELO localhost) ([10.245.244.189])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 09:15:33 -0800
Date: Wed, 23 Dec 2026 19:15:29 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Jonathan Santos <jonathan.santos@analog.com>
Cc: linux-iio@vger.kernel.org, linux@analog.com, devicetree@vger.kernel.org,
	marcelo.schmitt@analog.com, nuno.sa@analog.com,
	Michael.Hennerich@analog.com, jic23@kernel.org,
	dlechner@baylibre.com, andy@kernel.org, robh@kernel.org,
	krzk+dt@kernel.org, conor+dt@kernel.org
Subject: Re: [PATCH v2 2/3] iio: adc: ad4000: Use HZ_PER_KHZ and HZ_PER_MHZ
 for sample rates
Message-ID: <aywBsYey6CBthcoa@ashevche-desk.local>
References: <cover.1797985718.git.Jonathan.Santos@analog.com>
 <ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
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
In-Reply-To: <ebb3b9c9e8e8854fcd356f42e1a5fc0b3900b3ad.1797985718.git.Jonathan.Santos@analog.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Tue, Dec 22, 2026 at 10:34:03PM -0300, Jonathan Santos wrote:
> 
> Generic MEGA and KILO macros are being used to express frequencies
> throughout the driver. Replace them with unit specific HZ_PER_KHZ and
> HZ_PER_MHZ macros from <linux/units.h> to make the intent clearer.
> 
> Both pairs expand to the same values, so there is no functional change.

Suggested-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>

-- 
With Best Regards,
Andy Shevchenko


