Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245066;
	b=GyQtnEfAinvF1kxkrnBiXGZ91TIIip+ft13l8G8PIS10F0FvSaJ4WpQ/Vf05DuQxkYoG
	 kgX99h/wIjR/5slPTcTsgWEqpyGMuA/ZlwOeDxIhvw3LILnYa4MLUH5YEpHNj2k/h55a+
	 q7Q9zYzqffKFvoZ11MR3KyVT7wUSWwVvEN+JUG4pjnSp2BZCB5AipgMe0vITISP4RZQiU
	 LKP2PHzIIjAazW8RUoCLRX7bnWqiSY92cGnz5DDTB1oe2C2WtXXB4D52Jd9zXF3LpwXU8
	 1acMj6kwfyq3YDfqVKM6tPWyP1z7wpYFqrIX3omSLiqZD8Rk5tFVNu9HMtzztH8zrsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245066;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=p4KPuI8xBKQkTGU8QOB1VHK5D96Kv5ffEoWXalptxVg=;
	b=J76E7XsbzF4eIsKfnPCPUFvAvRIcY+uBuRsnqgwkjZqqU7vZVtLa67RMICGOsjoBmsKk
	 OrMVrD6ijletVwMj9hxQKjovnbdxUIpQEn1x+PtF8sBZJq41ne8xHpxJX30nKVzpshM0I
	 laTuqMpG3hvmhl5keG55Xj8+DTaubU2XjqSeGqcYGshx0dcSznJ0/m5beiHztUI6axJHH
	 Jg5VencDg7A7QEEKYEQWF+uxs/ypMpUN/GVAUffckn1MCLSBid8hf3ixjbTQCnv4GGTz7
	 uAROf+Zk1SZ4O10qjNW/YDFTFVOZYvuo8cy51ZkBcJRGwQg0g8Vg7Xx8iqZgxhzDD5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUk5Iox6;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3792606A31D;
	Mon, 14 Dec 2026 10:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3792606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FUk5Iox6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797245066; x=1828781066;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=p4KPuI8xBKQkTGU8QOB1VHK5D96Kv5ffEoWXalptxVg=;
  b=FUk5Iox61RU4kMaq/eqUSymKt3A7hgOVIuFTyR4+k0Xe363Jxksp9r/6
   ZEANOApCvsTS+9/s/v2obKBNPu3UQpYuvnI2M6CRdcdtn1zFU+qH4o8N7
   AiqnY641MTYBUsCXrBjEOFuijedswIsWkdA14QGjIHq+LP92cp/H9b/CR
   vYZvOX61C3aq/Cx3cQUeVSl7cdNF6G6sr2E+289931tu2buX1UuZZVmo9
   y+USFOJYlCLgQhXKEEVlIbhGGQjvMjFPjoonbMoBwSflJPkp7KxdAPdjh
   vQeagzO3iSsZ9EoODBo8MrDTR6TCvpS8fF7UMMk8PoL/K2LBpRmGEkCSj
   w==;
X-CSE-ConnectionGUID: VhCXYva8QReuZgyGjHTu/A==
X-CSE-MsgGUID: tVToOdSzRdWdYRolJKrpDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6179093"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6179093"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:44:25 -0800
X-CSE-ConnectionGUID: a8CQSxroQveT7nScxI9RVA==
X-CSE-MsgGUID: x+p1yGdJTI+lbEKojV+6dQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="17060386"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 02:44:22 -0800
Date: Mon, 14 Dec 2026 12:44:19 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: venkat.yadlapati@yahoo.com
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	=?iso-8859-1?Q?N=EDcolas_F=2E_R=2E_A=2E?= Prado <nfraprado@collabora.com>,
	linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org, phone-devel@vger.kernel.org
Subject: Re: [PATCH v2 5/5] iio: adc: mt6359-auxadc: Disconnect the VIN
 pull-up on errors
Message-ID: <ax_Ig2Hp0V7mCj9b@ashevche-desk.local>
References: <20261213-aries-auxadc-fixes-v2-0-ff69f02bb14d@yahoo.com>
 <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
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
In-Reply-To: <20261213-aries-auxadc-fixes-v2-5-ff69f02bb14d@yahoo.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 10:20:47PM +0530, Venkat Yadlapati via B4 Relay wrote:
> 
> When a VIN conversion fails, the pull-up stays connected to the input,
> loading what is connected to it. Disconnect it in all cases.

...

> -	/* If any sampling error occurred, the retrieved value is invalid */

So, this comment is still valid even if you move the code down, right?

> -	if (ret)
> -		return ret;
> -
> -	/* ...and deactivate the ADC GPIO if previously done */
> +	/* Disconnect the pull-up even if the ADC did not complete. */
>  	if (desc->ext_sel_idx >= 0) {
>  		ext_sel = FIELD_PREP(MT6363_EXT_PURES_MASK, MT6363_PULLUP_RES_OPEN);
>  
> -		ret = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> -					 MT6363_EXT_PURES_MASK, ext_sel);
> -		if (ret)
> -			return ret;
> +		pullup_err = regmap_update_bits(regmap, cinfo->regs[desc->ext_sel_idx],
> +						MT6363_EXT_PURES_MASK, ext_sel);
>  	}
>  
> +	if (ret)
> +		return ret;

Now the below piece needs a comment as well. In particular, how, if ever, the
caller can distinguish error codes from above failure and pull-up restoration
failure? And how is it supposed to recover (if ever) from the ambiguous states?

> +	if (pullup_err)
> +		return pullup_err;

-- 
With Best Regards,
Andy Shevchenko


