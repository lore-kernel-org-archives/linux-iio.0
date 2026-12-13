Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797170695;
	b=OraFJA4ntJ/VkBckb92AY62doyPwe3viG+6pTCfRKFbDKWoUKG3pV1+atJ1otHP2pMLJ
	 7w0q3/5SG3z4Y1K/pKHQ8inIc15V98DeQjunlrg5LYBCmB0IlcO+nN+mxe3RnyjmDedeh
	 pK02VMaCsr/ctHCsiF0WB1JldqpMN1wAGbsqvnNGsj32YBdI+prnnvA1lUov+TsUfHlUd
	 ofvgLW5TIRXRRkCfgnpQ5z2jaBP+kJm22TfHCJjeu8AOqbFn7xy8N7J4Q7wx++0cvgnah
	 SCTlKDKLbZ/ZwOKkFXtUVe/EeIXtbsXsqrb7IdU8Jj18sr1aJM4opMhnt9RytiXt9sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797170695;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=+pXcjPM0AXWvrpPG6A1gBHfqhsU+wSpv4QjWjJlD4Hk=;
	b=5VxrQTosq3JeNC55MFZzxQKHhhA1WiHQ/s9fWzkYBTrC7SB9AIEZqhC2KWjrRZTxEl8s
	 XoUD109G/tsah2brpF3O3CP9A/o5c/RhZES/u04SwIq/Kg33TX2qZcaGxqV630C8/pzCt
	 0crRajMQe8iqaSY1iaygx0EeElptza4rUiTr4+V2SWGXZPOFa7DUJ2JMM485XpuyJeKMq
	 CwEZYMWUFwc7vcSl4VU1xA+NMIeezsKLY0jJ7JaTyGnWxp3n2YwlsH8BIoFNRoFGQXHl2
	 VPQ094rP7hyqFn0S4dUHhGQxFCnzI9v4Of4gIVybx6gYAWpwLmWuuCgRJIvUyCyprIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aO266vbH;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD30D606A31D;
	Sun, 13 Dec 2026 14:04:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD30D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aO266vbH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797170695; x=1828706695;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+pXcjPM0AXWvrpPG6A1gBHfqhsU+wSpv4QjWjJlD4Hk=;
  b=aO266vbHi2Af6MYklXAadLTcinungxZ9r6B6SfnJaBVdpd2gvJ5Nr6dH
   usJo7e7ItunnjgxQvfC5KTqh/JxWidwADz8ZszhbvC/sIlWXJ6jvxOWhw
   jbXCUGR2r5KL1rJzDavUna6ij/f43B2iMV+bqaYcgqdfTRPeepfTsyoG0
   ZP3iJ8oQ5E7quRyAVgNurmP2Vlo5GkasLGmTM0CAnaCcqEtETDfCrbSMg
   d3OE0OiimPIzOuC1Cy8SsQAsNdYDwOveh++qm5Z8mL2UU/j3TWERgSq4R
   5yd8jm/U+9v/8LENVx7r7avgx2cgSCenKE6hQvoXfsKYCok3oJzwiQpb+
   g==;
X-CSE-ConnectionGUID: sM8neoIHRuCiZpVHwKiq1Q==
X-CSE-MsgGUID: rQ4st9GWT+a2RU+NRP6zwA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6276648"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6276648"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:04:54 -0800
X-CSE-ConnectionGUID: tHzcZUelQvqcCg0cmDqpTA==
X-CSE-MsgGUID: TctSJAbGTbOxH81Azxj0ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="18355966"
Received: from klitkey1-mobl1.ger.corp.intel.com (HELO localhost) ([10.245.245.96])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 06:04:52 -0800
Date: Sun, 13 Dec 2026 16:04:50 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: shyckless@gmail.com
Cc: jic23@kernel.org, sozdayvek@gmail.com, nuno.sa@analog.com,
	dlechner@baylibre.com, linux-kernel@vger.kernel.org,
	andy@kernel.org, linux-iio@vger.kernel.org
Subject: Re: [PATCH] iio: light: apds9960: Disable runtime PM on probe failure
Message-ID: <ax6mAljFY9q-g094@ashevche-desk.local>
References: <20261213-apds9960-v1-1-969115b7febf@gmail.com>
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
In-Reply-To: <20261213-apds9960-v1-1-969115b7febf@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Sun, Dec 13, 2026 at 10:41:28AM +0000, Suyuan Wang via B4 Relay wrote:
> 
> apds9960_probe() enables runtime PM and takes a usage reference in
> apds9960_power_on(). If a later step fails, for example because there
> is no valid IRQ, the error path only calls pm_runtime_put_autosuspend().
> Runtime PM stays enabled for a device that has no driver.
> 
> If the probe is tried again, pm_runtime_set_active() returns -EAGAIN
> because runtime PM is still enabled. The error path then drops a usage
> reference that this probe never took:
> 
>   apds9960 0-0039: no valid irq defined
>   apds9960 0-0039: probe with driver apds9960 failed with error -22
>   apds9960 0-0039: Runtime PM usage count underflow!
>   apds9960 0-0039: probe with driver apds9960 failed with error -11
> 
> Undo the runtime PM setup in the error path and power the chip off, as
> apds9960_remove() does. Return directly if pm_runtime_set_active()
> fails, because there is nothing to undo at that point.

> Found with a static analysis tool and checked by hand.

This may be moved to the comment block below.

> Fixes: aff268cd532e ("iio: light: add APDS9960 ALS + promixity driver")
> Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> ---
> Tested in QEMU with i2c-stub and no IRQ, binding the driver three times.
> Before the patch, the second and third probe fail with -11 as shown
> above. With the patch, every probe fails with -22 and there is no
> underflow message. I don't have the hardware.
> 
> Stepan Ionichev sent a devm version of this fix in May [1]. The review
> asked not to mix devm with the goto cleanup, so this patch unwinds by
> hand.
> 
> [1] https://lore.kernel.org/linux-iio/abf95e4e9a43c08ce429578ea067155ff5178d73.1780051096.git.sozdayvek@gmail.com/

Code wise looks okay,

-- 
With Best Regards,
Andy Shevchenko


