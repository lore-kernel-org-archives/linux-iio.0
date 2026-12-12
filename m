Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797039350;
	b=nReUs2cPxPLMo/Q/+5DhCX3+nVImZbe+1gPE6TOR2AbGlz19luU23FpujyxbpDCR0UlY
	 oXd2GRTWjiqDLygFFwkPfeqjUwSROBNADY4G4zhFnQlQTjtb7L9ZgZ+vKcYlyXB6oSkBv
	 1LGRI+1/Y1ksbg19r1dxdBOKhInAHXG/NCPWCGfjUBwM+QivfDpR/sZKEh7jF5MJZGz4H
	 R8j22zpnzhrbqZcyG6vEp8NGrurbMRHsW1dci05CgYfiZJZsCiVko/eeVAOcrFq/8LFu8
	 5NiDa0Rsn2YTtKmEIqgPw7TtaHSh56yYIpc56uyT/BrXxbrYEFHF3boVon4VZeGUwKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797039350;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Ttp+giSpg26mcuK0UkUSQ/d8gI+dPSc6fIiFM2HG8ws=;
	b=2vdLGkcRIz+Phur1qAAgbLrITNou3dkOyCaV27W5TlMwExtfLVnCo6zqTmzvy3+Lzzrz
	 S8e6s35lQOqdUWz6lA5+OUR1hyTeKiCFX9zGtOm8rLkSTim86dXgvmWVvEt7y+jHzgxPL
	 Wzo6agSCa9VD38dH/gEt6O8X3fQ6zy65XSH8WgWqg0lC2RwcOpwVAAM1KXIdQbZcEUfbz
	 fC6TJohQibgwcMnDp7yyG9MldMtsx2iuNmH4qHk/NKQ9eJ99Yb+tt2xXwub9lmi5jHYlu
	 nbMDTpUWiZaPlSeK56idLYmhwgWFxHXbwT4SzylVUkI4bp1jtDqtM16qp6Mnv3bT09w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5EYrqI2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAC72606A31D;
	Sat, 12 Dec 2026 01:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O5EYrqI2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6192C1F01562;
	Sat, 12 Dec 2026 01:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797039349;
	bh=Ttp+giSpg26mcuK0UkUSQ/d8gI+dPSc6fIiFM2HG8ws=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=O5EYrqI2SiP9/P8EbC+sPFYIPBwCfFv+8SwgQBVZF2q2yBPGSMY1G8NZkn5dIXqap
	 KuE8dkgw/mEvHwrHuaaoaPL3NO+I7J1cWdsQ2IOQb9hJYLoq7z7HoE2nFwCNjK4ybi
	 8r/ub53CyKBC3fwkCJfAbhA/0t5WbxiZem4K/mKo2KC7h4GX6DK3QJuTg0GgMmmigN
	 dih1at4BDHsOZusYywvrGI51j1c3OaoMbyCQDP0WFJuBxqPisuft0z2JBl/ym10fpq
	 YNbDj2BMikx7vFDuE+PWjq6OWFFs3x/+YTBwJ6dVHSglDU6hxxhrTVDXMdPgYqzzjk
	 0X097WBAT95XA==
Date: Sat, 12 Dec 2026 01:35:45 +0000
From: Jonathan Cameron <jic23@kernel.org>
To: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: andy@kernel.org, dlechner@baylibre.com, nuno.sa@analog.com,
 linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, Shan Rizvi
 <shan@rizvi.nu>
Subject: Re: [PATCH] iio: hid-sensors: Limit the poll interval when powering
 on
Message-ID: <20261212013545.57b5a28c@jic23-hlaptop>
In-Reply-To: <20261211185810.1284103-1-srinivas.pandruvada@linux.intel.com>
References: <20261211185810.1284103-1-srinivas.pandruvada@linux.intel.com>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-pc-linux-gnu)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 11 Dec 2026 10:58:10 -0800
Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com> wrote:

> When a sensor is powered on, _hid_sensor_power_state() waits for twice
> the poll interval read from the sensor, so that the first sample is
> available. On some platforms the poll interval is not initialized and
> has a very large value. This results in a very long sleep in
> msleep_interruptible(), and the user space process reading the sensor
> appears to hang.
> 
> Raw sample reads time out after 5 seconds in
> sensor_hub_input_attr_get_raw_value(), so there is no point in waiting
> longer than that. When the poll interval is more than 2 seconds, set
> the poll interval to 2 seconds, which limits the wait to 4 seconds.
> 
> Also when reading the poll interval fails, hid_sensor_read_poll_value()
> returns -EINVAL, which is passed to msleep_interruptible() as a huge
> unsigned value. Don't wait in this case.
> 
> Fixes: 2b89635e9a9e ("iio: hid_sensor_hub: Common PM functions")
> Reported-by: Shan Rizvi <shan@rizvi.nu>
> Closes: https://lore.kernel.org/all/179591783777.39.15448655394533903125@rizvi.nu/
> Tested-by: Shan Rizvi <shan@rizvi.nu>
> Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Applied to the fixes-togreg branch of iio.git.

Note that I don't plan to do another pull request until rc1 is available and I can
rebase on that

Thanks,

Jonathan



> ---
>  .../common/hid-sensors/hid-sensor-trigger.c   | 32 ++++++++++++++++++-
>  1 file changed, 31 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> index 60808e2430ca..33d38ea7b308 100644
> --- a/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> +++ b/drivers/iio/common/hid-sensors/hid-sensor-trigger.c
> @@ -82,6 +82,36 @@ static const struct iio_dev_attr *hid_sensor_fifo_attributes[] = {
>  	NULL,
>  };
>  
> +/*
> + * Raw sample reads time out after 5 seconds, and the power on path waits for
> + * twice the poll interval. Limit the poll interval, so that the wait is within
> + * the timeout.
> + */
> +#define HID_SENSOR_MAX_POLL_INTERVAL_MS	2000
> +
> +static s32 hid_sensor_limit_poll_value(struct hid_sensor_common *st)
> +{
> +	s32 poll_value, value;
> +
> +	poll_value = hid_sensor_read_poll_value(st);
> +	if (poll_value < 0)
> +		return 0;
> +
> +	if (poll_value <= HID_SENSOR_MAX_POLL_INTERVAL_MS)
> +		return poll_value;
> +
> +	if (st->poll.units == HID_USAGE_SENSOR_UNITS_SECOND)
> +		value = HID_SENSOR_MAX_POLL_INTERVAL_MS / MSEC_PER_SEC;
> +	else
> +		value = HID_SENSOR_MAX_POLL_INTERVAL_MS;
> +
> +	if (!sensor_hub_set_feature(st->hsdev, st->poll.report_id,
> +				    st->poll.index, sizeof(value), &value))
> +		st->poll_interval = value;
> +
> +	return HID_SENSOR_MAX_POLL_INTERVAL_MS;
> +}
> +
>  static int _hid_sensor_power_state(struct hid_sensor_common *st, bool state)
>  {
>  	int state_val;
> @@ -103,7 +133,7 @@ static int _hid_sensor_power_state(struct hid_sensor_common *st, bool state)
>  			st->report_state.index,
>  			HID_USAGE_SENSOR_PROP_REPORTING_STATE_ALL_EVENTS_ENUM);
>  
> -		poll_value = hid_sensor_read_poll_value(st);
> +		poll_value = hid_sensor_limit_poll_value(st);
>  	} else {
>  		int val;
>  

