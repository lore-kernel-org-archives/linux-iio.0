Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403025;
	b=j0BxRlQDUj4FxLUe64B362+1UV4yHH74bzRwK1iZs9cNmLUa/iGCqNi5QQw5qt/jCIHY
	 3rDDBBrmf26MefYP2+TODD7O8205C75kOB3q2cAFOu42XxtRMDd9rLEcP8wFiOKC4mh0s
	 +YUSr+MMW8uyvsvHKCT5bOSZBvWcMAWXufE4RIzr1Jp9VbTRVxXvkAZCmhbgaPmLIVbcu
	 mmReHs32thmtIqY5nm56zfLSpUGtnx245wEKRHVx0L/evq4aRzbx+QpVg3FCujgmrkTu8
	 smoxIaM3b1BgwCnP+BDO/BPIrfO2E+i2Y9LOyCtR2QcGai+jjKTRzhVGLt3WK2h2Reg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403025;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=rQopyY7jG3wdbFKjNlPXvlRxN3mQIoU8gXQaJ3fLASg=;
	b=tt74NYpgn65cqoagVRtm0vdWm5QvUQU6MnVmXSbN/kWGoAmBMieah8zN8lAFl8Os1f3k
	 84Hcy2wrurk2HFQIMFzJl3Pknfkv7YuvuXSNqCcCpau5yn/grIA2zZaOtKnH19DPLbtM+
	 lRYgL+06WUiQDulDyZMYFnH6qeP8sl2wmmKwAV/XkVjuL3oSoDLMLlYdV9uNMT+3nxWq1
	 kK2ax2zQY6SOGuKyjYA7wKAn3LjJmR50cZr1x5NFjYDW4airB76d/3JaC6x103I6DnPV+
	 KigfHajq6dK+J8Ymlz85ZSoDUYEoSGiskV/Imni35KBGwGASsRVeOHYyupqnw8usg6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m8BKAtDA;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05213606A335;
	Fri,  4 Dec 2026 16:50:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05213606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=m8BKAtDA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796403025; x=1827939025;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=PAEtcbgd/hJzA/Ve0Ho/09Z0O8BvuHs1rtNDo3r4h3c=;
  b=m8BKAtDAPfOHDooVnFxGe2C6c1QzFvP4Yewy3oCb6culs5Mrvod/L51w
   u4vany8MJdx7nLVsC8tqt/SL89votThjWfsa0/uByOmhaZL+JQM77knAr
   +DWSr3Sl8GO09/43NWENHRWp4XssocjYT13bWu5Dv2AP1rvckT6v/G8ae
   /2edZS7UZiSJGB3QukwWQwbogM3punVEsb6BJRJvBZXWljrVydzHxl+WI
   uHqYrMbuYZ4Q7ZPpl3fgz3g9s+yonDnXpL2lPgxW0GKK9sxayGjMYdaJg
   LnNj6RhZgor8r4NUEFCHtF7QLBGmcEpoHW/a63Mxt0ErQ59z5XP0370XL
   A==;
X-CSE-ConnectionGUID: 7BjchlRRRPWL+vU7Ltrd/A==
X-CSE-MsgGUID: PrNvmpDLQq2iWOK3IswGvg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="18305"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="18305"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:50:25 -0800
X-CSE-ConnectionGUID: ckkNFZnMSaCDWLNOGqZ+CQ==
X-CSE-MsgGUID: gfUG7RicRrKM1/F9IZbtCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="13907339"
Received: from alekseim-mobl.ger.corp.intel.com (HELO localhost) ([10.245.245.10])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 08:50:22 -0800
Date: Fri, 4 Dec 2026 18:50:20 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Yuansheng Yang <0xbeac@gmail.com>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Nuno =?iso-8859-1?Q?S=E1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] iio: trigger: loop: fix use-after-free on configfs
 removal
Message-ID: <axLvTO2L7V8OmA7V@ashevche-desk.local>
References: <20261203193202.550807-1-0xbeac@gmail.com>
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
In-Reply-To: <20261203193202.550807-1-0xbeac@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Fri, Dec 04, 2026 at 03:32:02AM +0800, Yuansheng Yang wrote:
> Removing a loop trigger via configfs frees struct iio_loop_info in
> iio_loop_release() while the trigger is still referenced by an IIO
> device, and leaves any running loop kthread behind. Later disabling or
> re-enabling the buffer calls iio_loop_trigger_set_state(), dereferencing
> the freed iio_loop_info via iio_trigger_get_drvdata():
> 
>   BUG: KASAN: slab-use-after-free in iio_loop_trigger_set_state
>   Call Trace:
>    iio_loop_trigger_set_state
>    iio_trigger_detach_poll_func
>    iio_disable_buffers
>    __iio_update_buffers
>    enable_store
> 
> Serialize iio_loop_trigger_set_state() and iio_trig_loop_remove() with
> a mutex. In iio_trig_loop_remove(), stop any running kthread and clear
> the trigger's drvdata to NULL before calling iio_trigger_free(). In
> iio_loop_trigger_set_state(), return 0 on disable or -ENODEV on enable
> when drvdata is NULL, and avoid storing an ERR_PTR() in loop_trig->task
> if kthread_run() fails.

> Gemini was used to assist with code path verification, QEMU KASAN
> reproduction, and drafting the initial patch; the final code and this
> changelog were reviewed and edited by me.

This should be moved to the comment block.

...

>  static int iio_loop_trigger_set_state(struct iio_trigger *trig, bool state)
>  {
> -	struct iio_loop_info *loop_trig = iio_trigger_get_drvdata(trig);
> +	struct iio_loop_info *loop_trig;
> +	struct task_struct *task;
> +
> +	guard(mutex)(&iio_loop_lock);

> +	loop_trig = iio_trigger_get_drvdata(trig);

Leave this line as it was before...

> +	if (!loop_trig)
> +		return state ? -ENODEV : 0;

...and just add two conditionals to each of the existing if (state) branches
below.

>  	if (state) {
> -		loop_trig->task = kthread_run(iio_loop_thread,
> -					      trig, trig->name);
> -		if (IS_ERR(loop_trig->task)) {
> +		if (loop_trig->task)
> +			return -EBUSY;
> +
> +		task = kthread_run(iio_loop_thread, trig, trig->name);
> +		if (IS_ERR(task)) {
>  			dev_err(&trig->dev,
>  				"failed to create trigger loop thread\n");
> -			return PTR_ERR(loop_trig->task);
> +			return PTR_ERR(task);
>  		}
> -	} else {
> +		loop_trig->task = task;
> +	} else if (loop_trig->task) {
>  		kthread_stop(loop_trig->task);
> +		loop_trig->task = NULL;
>  	}

-- 
With Best Regards,
Andy Shevchenko


