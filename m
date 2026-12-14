Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261763;
	b=iW+lHde4AduJoTWornny4akauwCcudJFEG5g58F/jMi1zdbpJLNrQPP2IF1iKV3FWigh
	 mm+bNCFIAH7V4mOzniGG9oWmTMZ8CetbPIc2esCWI3mByYF1jR0gtYNPCOtHalxSO5+NB
	 GCqOdEeAXdrd4gmaZ9oG2IpKi84IcZn6dLBlu5mW06/2HOrXyvVhC78FpSK97GgUiPxrh
	 aQhnmP4DEs/Q0Rbx1jjKdEVQQnlVtiomLw47GqawP9/O3eezoBaayeNeUwY7Ah1MZWN/G
	 lzfwBgpzTTJDnz0PlM6qku/CgILG1qwrf8ryEUhPeplGAGC230eLx37JQL5F65K3A+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261763;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:Organization;
	bh=UNqkjl5RVnHxZgn4q6UqcMd7lq9HFtNX6FHyU9uT6HA=;
	b=ygmpTPWk1BxB6IPO7e+fN2VTGPoFdD9qI35j5VWXipSn6SEbLyKlZriZ8GHIddUVsARE
	 KXbK79JtdBGiuOssMG8p6rN9JBMHXCQFC4ix6QZkjeyQbyTmWb1NbIsaNPm0iqJpoaDv/
	 Iw8ZeHZDumAuQw4cNKtI7zk2lG/yku0TVBQ2HmEk8g8K0S4WCxyTv4b/M2qgulMXKxJAy
	 aLOWk36DVcrRXqx+xj7t6s2w9hreI/98o3PYnYkvncAblUhaQTbvcUCOhlDPXIPJc+YLJ
	 wzk1enwKr6Xu00JBsFIj7CxwCrKmZWdF2Tjw/eMNOmfvVxYvLzF450d5RD1Zn6jNJqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fQ3kuNXr;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A28606A31D;
	Mon, 14 Dec 2026 15:22:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fQ3kuNXr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797261762; x=1828797762;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=UNqkjl5RVnHxZgn4q6UqcMd7lq9HFtNX6FHyU9uT6HA=;
  b=fQ3kuNXrCiKQOJOFD7h08OrU/cK+WRKfd0o10oIuZhQg9AGbKcKrSxQP
   NpqNfZQc4oAxX4POteehVXn1S+IkXMP3NWlRrS3hfg/U9lLrPkfw4E/PH
   grrxbN1piiBaZID2o7Rg/YFcV0xaiGPNSATpAxNbswk6Oyrof0gQAEULU
   tFoOt6NwtwIAXeGtmWhOx2j/LAnP3GM3jcpPHXI8oIpxHhnoVi5dgO9Dy
   jL+qtpZxGvi3X83nF04BKMd4Po1akqIhbRvy2eOI5hzS948+mbfVRsjhs
   XtS0HCG198QnO41SX2ns/PBQo75sjmjxtXsZi2/oah5HkX4dfGRCJDh15
   Q==;
X-CSE-ConnectionGUID: MlnNnV8KQv+LhFmOpTMLHQ==
X-CSE-MsgGUID: KQ24zUMyQ5K3dfSAKI9CPg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6178463"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6178463"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:22:41 -0800
X-CSE-ConnectionGUID: d7Z1jfRTR7W0WxXF1tKFkw==
X-CSE-MsgGUID: lCzCLcbAT2iEfH6cUpaIUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="16582461"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost) ([10.245.245.206])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 07:22:39 -0800
Date: Mon, 14 Dec 2026 17:22:37 +0200
From: Andy Shevchenko <andriy.shevchenko@intel.com>
To: Nikhil Gautam <nikhilgtr@gmail.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org,
	jic23@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
	andy@kernel.org
Subject: Re: [PATCH v7] iio: chemical: ccs811: Make sampling frequency
 configurable
Message-ID: <ayAJvfzJOfVQxvku@ashevche-desk.local>
References: <20261214113251.15956-1-nikhilgtr@gmail.com>
 <ax_Y-ab6ei0-GvbJ@ashevche-desk.local>
 <6adbcb1a-e014-4324-95bd-2ce2957acfa9@gmail.com>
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
In-Reply-To: <6adbcb1a-e014-4324-95bd-2ce2957acfa9@gmail.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs, Bertel Jungin Aukio 5, 02600 Espoo

On Mon, Dec 14, 2026 at 06:15:31PM +0530, Nikhil Gautam wrote:
> On 14-12-2026 05:24 pm, Andy Shevchenko wrote:
> > On Mon, Dec 14, 2026 at 05:02:51PM +0530, Nikhil Gautam wrote:

...

> > > -static int ccs811_setup(struct i2c_client *client)
> > > +static int ccs811_setup(struct ccs811_data *data)
> > >   {
> > >   	int ret;
> > > -	ret = ccs811_start_sensor_application(client);
> > > +	ret = ccs811_start_sensor_application(data->client);
> > >   	if (ret < 0)
> > >   		return ret;
> > > -	return i2c_smbus_write_byte_data(client, CCS811_MEAS_MODE,
> > > -					 CCS811_MODE_IAQ_1SEC);
> > > +	ret = i2c_smbus_write_byte_data(data->client, CCS811_MEAS_MODE,
> > > +					CCS811_MODE_IAQ_1SEC);
> > > +	if (ret < 0)
> > Why ' < 0' here?
> 
> i2c_smbus_write_byte_data() returns 0 on success and a negative error code
> on failure.
> Therefore, checking ret < 0 is sufficient to detect errors and follows the
> usual convention
> and move forward for storing mode_idx.

So, but why do you need to process with positive returns?
Are they even possible? Note, when you put something into the code it makes
reader to think about it, and here it's exactly the Q reader will ask and (most
likely) waste their time.

> > > +		return ret;
> > > +
> > > +	data->mode_idx = CCS811_MODE_IAQ_1SEC_IDX;
> > > +
> > > +	return 0;
> > >   }

-- 
With Best Regards,
Andy Shevchenko


