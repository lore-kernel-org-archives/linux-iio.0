Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797954335;
	b=XYjmqkPE4uNnOpJfTqbd0/JeelGEAmdFbSRng2BlRMJFvoerG0Wm4P2Vn15RuL6kFkIg
	 zNSd6ADI3UF2O7fmPk+l1x3gtHT0Sx1HC7ovs5B+KzGh6dIgOTPEY2EJSeEMo5Q9GAELH
	 cNn6X6KuZ1NqS5srJYcslVpeo6gZhC9FWxX3G5o+rWIQt4LUWg7+9yhb8ldw1BOT/cJLH
	 rb/I07XRp5yNoi6n81MCR6+0oRRSaJR4uJtO53oPx0kS6qKwRmDo5K8QT+X8/QYO1NkVx
	 6yc+7BIuBgEvN1m5RGWTF2OII2tbLHemJnxqBChe11eWB82Pzfcim2tS/h9p2n/oAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797954335;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=rRZFWj9f/KKzdVwbjzZmuThhF1fKdO49beup0nuWDDU=;
	b=TSzLA5YeWQWBgg+ilclij5JwBHQkWi7l2mZBIivU/d2VOKb2ALMaa3+PxTLY83gZMtqI
	 Gap9Ns6wcwttZa/viGmj4BwVeoICNdSGPXlwZ4/VFIJc6xOwK3XxpTnHFxrX9E2C5uoR3
	 Mmmu81J4MBld80W5jEp5yv+4XYn11A6JPPmFXVk3mXzSuY6sfC25U3LHzm2y3MR0dH7gy
	 4wULNjymCXGxx+1E/+SaPOx/kf662R5jEWi86akMttwAoLNqat/9jFbr7n6Ni1g+KpNi/
	 L8A8sY2ByVqy8JCQSGoqnSKW4oDQTJiwKgvc6m08cW1Jznx1NrEAyWc/JVmeAMnKRig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YLle4uFJ;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 721A4606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 15:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 721A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YLle4uFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797954336; x=1829490336;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=rRZFWj9f/KKzdVwbjzZmuThhF1fKdO49beup0nuWDDU=;
  b=YLle4uFJx8QtQNuA/9g14asEiLgpb0yAk2IQx8xtJf1qT+/BT/0C+xnS
   cGQ2Hv+k/O76qfPnRtHdw4yl5Qq+/MlEXOqEThwtnlDXEuoyA1KOovDSE
   TFgWwLFmq00EoIJUHgQfE3Ox/NiZRbUhmr1oN8C1Qww2P2t/bTbKXA0+e
   SkAQxIHUYH2yJBgebU7UUetJUk37LAw7yebu2Vi6SGJ4h7mET24yVH4i9
   PBkoWNoiu3BAw3xgOB75yDnyKSoqCI23hJLdoOurTE70XvyxPyY2FdpeK
   MlgiqNlcC/vZM/KtqcdIdeYYj3SR+Wk7tBw17TgwU5acvLgEPafcZwW+Q
   A==;
X-CSE-ConnectionGUID: QVQ7oKE1SYmD+gDphcbTXw==
X-CSE-MsgGUID: HsxT6WYFSeuWBMunN0Teug==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7036964"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7036964"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:45:35 -0800
X-CSE-ConnectionGUID: WuyP5xHATIy33XufJ0AlqA==
X-CSE-MsgGUID: lLGUvxSSSBiB5GYLA/L/Hw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18849637"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.252])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 07:45:33 -0800
Date: Tue, 22 Dec 2026 17:45:30 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: weidongw@illinois.edu
Cc: Jonathan Cameron <jic23@kernel.org>, Crt Mori <cmo@melexis.com>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org
Subject: Re: [PATCH v3 2/2] iio: temperature: mlx90635: Reject zero emissivity
Message-ID: <ayqbGse5b-752c2L@ashevche-desk.local>
References: <20261221-kbug-l2491-v3-0-b059ea89621c@illinois.edu>
 <20261221-kbug-l2491-v3-2-b059ea89621c@illinois.edu>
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
In-Reply-To: <20261221-kbug-l2491-v3-2-b059ea89621c@illinois.edu>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 21, 2026 at 04:42:50PM -0600, Weidong Wang via B4 Relay wrote:
> 
> mlx90635_write_raw() accepts emissivity values below 0.001, which are
> stored as 0. The object temperature calculation then divides by a
> value proportional to the emissivity, so the next object temperature
> read triggers a divide by zero and an oops.
> 
> Reject emissivity values that would be stored as 0, and return -ERANGE
> for positive out-of-range values.

...

>  	case IIO_CHAN_INFO_CALIBEMISSIVITY:
> -		/* Confirm we are within 0 and 1.0 */
> -		if (val < 0 || val2 < 0 || val > 1 ||
> -		    (val == 1 && val2 != 0))
> +		/* Accept only positive values */
> +		if (val < 0 || val2 < 0)
>  			return -EINVAL;
> +
> +		/* Confirm we are within 0.001 and 1.0 */
> +		if (val > 1 || (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))

Same comment.

> +			return -ERANGE;
> +
>  		data->emissivity = val * 1000 + val2 / 1000;
>  		return 0;

-- 
With Best Regards,
Andy Shevchenko


