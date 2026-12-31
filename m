Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.251.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798741978;
	b=SlJyyLW1SjO5SDtRw3q7a7ZB1wBRwVxKdW9oeDHu/Nhghi8i8vltAG8iWdrkl6S2LDMA
	 NTXuZCqEiTkBDuAiFTMCLq84tJf6Ox/Pxo3rg8t0W9txVbaJeUoji4QO+nW9pwGdxuqwo
	 prOk6X94hefgtjtwhL8d/G8tR5EwVT8cNgBR3+EeUFNrAD9AlRRvgE4dRiWy3X5iPy5l6
	 J+9V+YdWKUdbolumuMzvgDRYbG9a6eBW04dbG+5PYP1y0ecggz56K6PxM9g6Aj8agux3s
	 JTV8DZxK9gpYGzE3g6hiOVv7Pev1UokmT5njqtk8D1XSxGkv9cwBZY46nW1cyi0qjlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741978;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE:DKIM-Signature;
	bh=XsFZJZiD+MeYKjDHIk2Bs527FC2Uwx6qrQuCWH/7fVo=;
	b=NGTKAKcmBkYw0RK0Jmu9qnIQAVR+Mi9BDe38XJtknPvHdPAVBjwBlBc5wBj9BQnsRjC6
	 c+XdggF7khnpGJ8DET6S6/Eu5v4DmPsgAOy+5KMTzoaz9r0CBdz88NGIEhWVO5J9V9rcn
	 QlZfKeWidwdcuUL4f6b8m7S358p6UycTWDKmiK3jfyHSI57K9ayoVCtqX4o6arpjlKVz/
	 LRW+gm3Uch+6akyDTov+nL4ncEpKxG60Xk9zvMflRV5U+cqDs0F5IoCHORrTmsuI99t11
	 0SQtup9s4aq6xGaYX4F7edh6/2MDH/S9bcqCit3RP6ve3VCDCBxjRrwYeoBWJjPFqbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.33.251.8
Received: from 13.mo584.mail-out.ovh.net (13.mo584.mail-out.ovh.net [178.33.251.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE4BD606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 18:32:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE4BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director11.ghost.mail-out.ovh.net (unknown [10.110.0.52])
	by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4k0bCj4MYMz7ycn
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 18:32:49 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-gp54s (unknown [10.111.174.14])
	by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D7216C2914;
	Thu, 31 Dec 2026 18:32:48 +0000 (UTC)
Received: from axos-project.com ([37.59.142.108])
	by ghost-submission-5ff4cb4fd7-gp54s with ESMTPSA
	id 8zfDKNCfNmvAGgUA+x9ulg
	(envelope-from <ardox@axos-project.com>); Thu, 31 Dec 2026 18:32:48 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-108S002fdf6478a-f477-48fd-93ae-fdf5e98ad2ae,
                    E1AFDC45E35E22F67BE3F86402259F9F462CD13C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
Date: Thu, 31 Dec 2026 19:33:04 +0100
From: ardox@axos-project.com
Subject: Re: [REPORT] Shinetech ASUS HPD 3277:0059 also affected on Zenbook
 S14 UX5406AA (PATCH v2 0/4)
To: lxldev.contact@gmail.com
Cc: jikos@kernel.org, bentiss@kernel.org, jic23@kernel.org,
	srinivas.pandruvada@linux.intel.com, linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org
Message-Id: <47AXQT.ZJKC2XWEHQV81@axos-project.com>
In-Reply-To: <CAN0v7Ap1dxQjPTYMUf=kUWXuGUV9+kDcsMsug4xOROe5C1wKXQ@mail.gmail.com>
References: <CAN0v7Ap1dxQjPTYMUf=kUWXuGUV9+kDcsMsug4xOROe5C1wKXQ@mail.gmail.com>
X-Mailer: org.gnome.Geary/46.0
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
x-ovh-tracer-id: 11515985723990338204
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTE4bpbiHVXBFfiCJ6CNeH5OXAaGKQO/2ugvW8xyZm7R9UKWIiLOlKPhIkLKKmBldzm8QUsEonJSs52I4HFGHUYBM+/lsACdQuxjSVJfNEn5phmKUqc2KGawXaNu6sO0FW2VNPDRmWmh3gL2IdUK1uEFyJhgXc59Y5dDISWfqohU0cbblj+WDwyXgMpluVHCDmJcPI+AlEc21rdJ4eLaKH2Nkm5fQwO6u1LoFZIgVfKM2SQIc56dHRaJ69pbkwWCWp0TJzCjJXDYqPRnS/nvL1faP6lFr1tUlbgzqgaMswSCijbzLRqx2TmPVT6Sw6AZSkS1ua9meURNdytx45ZlONWjB3T2V33khZECT3Ru4zXyfVQ2ERa8vrsXIbszAKrvQlYZ8emLZuuIUOKoPC/OlgdkZxxKpNZ+hm+SILy8OHf/zlyjBFb8977l0h+gCzIZAJ7Pjiwche/MVY7hPQeP7CklrFfILgXQa+0D9LZIbOcvh9t6BwGj9WDWvqd5WfQnYTcX0CwUPWqlFoBFMrIRVrnSr0+fQZy3/s/1ZvKmrAVSSkWcyM+ssqrmwo/i9Gcyq5WuEQf2fpRWRIX7DJ1yTZNl12N+FL17kvMlBchmKuxUzTuQHtMQDmu2+glVSEelKu678pvNPHG0t0cG+LP/OwOHfdZWBkIa1GpvcnO7UiGX8A
DKIM-Signature: a=rsa-sha256; bh=XsFZJZiD+MeYKjDHIk2Bs527FC2Uwx6qrQuCWH/7fVo=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798741969; v=1;
 b=L6riAD8UhwsppuN1qLKlGjPtJ/yeCBGUtwfUOaj8Oda7CCtv3pou7wRpuMy+Ij2mU9sfoQ97
 P6cDUKKC3a3TMNhHmgHrvCSR15yib98fvIYHIUXafC9T8jjjlRD8GIequFgEa1LViHA23UwFXDJ
 B0TUqYrxMIRH3uCBS0adbOrCet46SRxN8MmBTus9MDYWEnSsSvwCjhC8POIMXgriRg0x/Ja8CVL
 YIC2lM4XFPxbIrlufiRJS7xc3aVRwiZ4XpMkTWvh1REBhA1kMb5251tBhHHXtkPIUebs6rrAsVM
 VDCqDFb/XddpEBDOxIANUbB1+A5HErNPlJwG04S7ieFCg==


On Sun, Dec 13, 2026 07:19:41 -0800, lxldev.contact@gmail.com wrote:
> Hello Adrian and maintainers,
> 
> I found the December 10 v2 series "HID/IIO: Support Shinetech ASUS HPD
> sensor and harden hid-sensor-prox" and would like to report another
> ASUS model with the same USB device ID and similar symptoms.
> 
> Series reference:
> https://lore-kernel.gnuweeb.org/all/20261210184910.14167-3-ardox%40axos-project.com/T/
> 
> System:
>   ASUS Zenbook S14 UX5406AA (Intel Core Ultra 9 386H)
>   BIOS UX5406AA.310
>   Arch Linux, kernel 7.3.8-arch1-1
>   iio-sensor-proxy 3.9-1
> 
> lsusb:
>   ID 3277:0059 Shinetech ASUS FHD webcam
> 
> The proximity IIO device is associated with USB interface 3-5:1.4, HID
> device 0003:3277:0059.0004 and HID-SENSOR-200011.2.auto. Its name is
> "prox".
> 
> Observed sysfs values:
>   in_proximity0_raw: 1
>   in_proximity0_scale: 1.000000000
>   in_proximity1_raw: 50
>   in_proximity1_scale: 0.001000000
>   Both proximity channels report sampling_frequency 10.000000.
> 
> During an informal test involving changes in position relative to the
> laptop, the two proximity values remained unchanged.
> in_attention_input changed from 0 to 255. I have not established the
> meaning of these values or measured the firmware's presence threshold.
> 
> udev sets IIO_SENSOR_PROXY_TYPE=iio-poll-proximity. iio-sensor-proxy 
> logs:
>   Found proximity sensor but no PROXIMITY_NEAR_LEVEL udev property
> 
> monitor-sensor reports no proximity sensor. The separate ambient light
> sensor is working through Intel ISH, not the USB webcam.
> 
> These observations appear relevant to your patch series, although I
> have not applied or tested it. I am reporting the additional affected
> model, not providing a Tested-by or asserting that the series fixes
> the symptoms on this hardware.
> 
> If additional HID descriptors or raw sensor diagnostics would help,
> please let me know.
> 
> This report was prepared with AI assistance; the logs and observations
> are from my actual hardware.
> 
> Best regards,
> Eser Kubali

Hi Eser,

Thanks for the report. Great to see another model affected with the
same sensor (and on Intel too, my testing is on an AMD Zenbook
S 16 UM5606GA).

Seeing `in_attention_input` jump to 255 (0xFF) matches the NullState
sentinel issue this series is trying to address. We're currently pausing
v4 to finalize the IIO ABI design with Jonathan Cameron (handling
presence via IIO events and exposing sentinel values cleanly instead of
clamping them in the driver).

If you're willing to share your HID report descriptor dump (e.g. from
/sys/kernel/debug/hid/0003:3277:0059.*/rdesc or hid-recorder), it would
be really helpful to verify whether the UX5406AA ships the exact same
971-byte descriptor and enum offsets as the UM5606GA.

And once we land on the v4 design, having a second machine to test it on
would be awesome if you're up for it!

Best,
Adrian


