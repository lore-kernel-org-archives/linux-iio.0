Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.165.38
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251801;
	b=In+zruMsF5uJ/cCqMU+WcyDu+k1UrpQoQQ1OmNT6WUMEfvO9iS4d/F0RLpdk1I2It0Cx
	 zk4HlY2M4iBTXtN8J44t6Ph/09H5JKqNWoL5uCF2wjQk6cxyDLSdUF5SZ+UuKWvdas1Pt
	 QrkPAG+Y+5RhzM0dAxAjjb/GVbb9RDEFJIKH4HtWK4FxWGniQ/duiFM2KZaiGtSoYcN13
	 Wai8u9Rj8uUMq9QOnreemqu3vp5rLofSMiy/plPfDLbQMaKqH1VHI9+/f5UhGmM/RtqNa
	 676+YhNHK6EfgWBFf15OA42W1o40cnABqjj/s+yt8y0X9U65ygN6EnySKDONEgvjw+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251801;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=SLjbvwZTlqO7r3DQmhTwDNNqtJ4OicmZ1G2QCTFV3kY=;
	b=BHsWVM2AnVkSv/Llt4bzk+lnMrpYOwLlC4zjDisFLoFoTfSm73dUPWjc1f92Ibx9Vy36
	 gsx4bp0PyT+itbcsUHcamv/JCPkBw1fW9r21AjTqHxvu0HA6SapYBQImR0b23BQQPK9W/
	 tfFJWb7CKPpEe0Papnf5JlILGf3YtWyb+pXUsgZticNAF/FbkFq7Dbj7yxIjlhId2WAZQ
	 23fry/U1YFFf+gl56UgULk/Yz8ZWMOUgUDjirVC8MB3913wYh+PFiTxpnO3FBsXhNw48w
	 WEkCX29Bm5fUtGpRvXqDRdeT0nGeUgd2/vCwWnN3mhbspexXUmf/RtaCRq+pyRORqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.165.38
Received: from 6.mo560.mail-out.ovh.net (6.mo560.mail-out.ovh.net [87.98.165.38])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 523D4606A692
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:36:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 523D4606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.0.178])
	by mo560.mail-out.ovh.net (Postfix) with ESMTP id 4jp06V2SC2zBGV9
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 12:36:34 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-v6q2x (unknown [10.110.178.32])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D640CC113D;
	Mon, 14 Dec 2026 12:36:33 +0000 (UTC)
Received: from axos-project.com ([37.59.142.107])
	by ghost-submission-7ccd8bbbb6-v6q2x with ESMTPSA
	id 4YnXJtHiH2v7QjUAQcvvKw
	(envelope-from <ardox@axos-project.com>); Mon, 14 Dec 2026 12:36:33 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-107S00176fa34bb-92fd-4c82-8ed6-b571a2063e55,
                    EC41BADA061CB7C1022A73FD914CFC8E104BB868) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:185.13.180.223
From: Adrian Arjoca <ardox@axos-project.com>
To: jic23@kernel.org
Cc: ardox@axos-project.com,
	bentiss@kernel.org,
	jikos@kernel.org,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	srinivas.pandruvada@linux.intel.com
Subject: Re: [PATCH v2 4/4] iio: light: hid-sensor-prox: Initialize default low presence threshold
Date: Mon, 14 Dec 2026 13:36:31 +0100
Message-ID: <20261214123631.49292-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213190001.19e397b4@jic23-hlaptop>
References: <20261213190001.19e397b4@jic23-hlaptop>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 16344125999178050133
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: 0
X-VR-SPAMCAUSE: dmFkZTFHPTqL8X8nt41ZiuTsI5+QAhSTp/epa44e5h7qm9BYdno3+bdvotM25KiXMA4AYOL5dqDk2RO/bVUUJ8CDslg+iL3AalDmWLF4VAqk0sOGhFXf89Sd408NhJJ8lkADP4PAf95/ydhQJJd0YqEl0yFJ0pamp8ccq7jF6SQIoabguH9tVtgzosC8vOCMOAEM25WrLxy0t+AtSe6qOw/rEu3Qdv4fi+U2CmSwR+XLuzY+lus3tfiJlpNqN0Q8tWh1he0mhN+9Lb/Epi7Vns5UOFnD+JqohNuBpho2Qp9IVH1I3mWqSOOFpCCZJbzKgi4pex6YWzoeMBR9PNrd5MttETbsDUyayCd2qd5fsemzmBuFWfmj7qsZtj00P4S2hZKqVGhMgABeanrIVU1bqYBXSbQT7fBFi3KbSLfPBKkPlSZUlIkYauTRIzBXE5k9IJE1sq2K7KQfrRMh2s74jrXigQulPBBTWGbjuIhMLx+ITJ2QMqjeZmyeKr2Y6ESi0T5kbk9KRHjk4I2PT9RLUWbLhoNno9acp+sTTR3GoCLtFlyPeIH/NsGXrnRX7E/K9NFDf5H0KIhmmJxi9/Pn1kwdqwFFV6/vnrXvXiDSpq4tdqH/t6BlBPL4SflONyWwcErTpbkqpqI/sn8dqVp+bRZVGE7QcmfTcFfl+c53DMIeg+qOtA
DKIM-Signature: a=rsa-sha256; bh=SLjbvwZTlqO7r3DQmhTwDNNqtJ4OicmZ1G2QCTFV3kY=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1797251794; v=1;
 b=k1+CuGsu4zX/EKu4mr4nmENe267k/pA87w6htDs8Py9ou1x0YVvsvPc22+Ak4QVjAIDMfrUs
 xhVpcJ4Hjj2K+a9XZd2MGM8pCjtfQMsy8NUb+CET8hEdGGTrg75XA5CTmGp0nPk3Jef0gm7b7bG
 caiNreTw9dxWWVUAlYPh+kz11HK44XJVDslI5qVG99ASfjHk3LmqNV2wQMxAJYZCPbHiDJ6i7zy
 D6W7JCFnKQ+J3nO8oiYgtuhXZbe71LbaFo/WbmVIa0Z3X7906JC3PcPlWfwGAkAVf6f4iCFJTjH
 6kVLMYxAlGR6mPpA1E4AdgrOSMKEgFr8rBMXXLuB5PquA==

On Sun, 13 Dec 2026 19:00:01 +0000
Jonathan Cameron <jic23@kernel.org> wrote:

> > On some HID Human Presence Detection (HPD) sensors (such as the
> > Shinetech ASUS HPD sensor), the low presence distance threshold
> > feature defaults to 0 on cold boot and after system resume, preventing
> > presence state transitions from firing.
> >
> > Query HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW during probe and on
> > resume; if unset or out of range, initialize it to a sensible default
> > (1200 mm, clamped to the device's reported min/max feature bounds and
> > converted to the attribute's HID linear unit exponent).
>
> What is the impact of it not being set?  Can userspace turn it on later
> for example?  I'm not entirely clear why a kernel fix is the right choice.

Without this threshold set, the firmware leaves it at 0 on cold boot and
after s2idle resume, which causes presence detection transitions to never
fire at all (presence stays stuck at 0 regardless of distance).

Currently hid-sensor-prox does not expose
HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW via IIO sysfs/events, so userspace
(such as iio-sensor-proxy) has no way to configure it. Initializing a
sensible non-zero default in the driver makes HPD functional out of the
box, while still preserving any valid non-zero value already configured by
firmware or userspace. If exposing it as a configurable IIO attribute is
also desirable, that could be added on top as a follow-up.

> > +static int __maybe_unused hid_prox_suspend(struct device *dev)
> > +{
> > +	if (!hid_sensor_pm_ops.suspend)
> > +		return 0;
> > +
> > +	return hid_sensor_pm_ops.suspend(dev);
> > +}
>
> Should this be using the pm_runtime_force_suspend() helper to avoid bothering
> to suspend the already suspended?
>
> > +static int __maybe_unused hid_prox_runtime_resume(struct device *dev)
> > +{
> > +	struct iio_dev *indio_dev = dev_get_drvdata(dev);
> > +	struct prox_state *prox_state = iio_priv(indio_dev);
> > +	int ret;
> > +
> > +	if (!hid_sensor_pm_ops.runtime_resume)
> > +		return 0;
> > +
> > +	ret = hid_sensor_pm_ops.runtime_resume(dev);
>
> Similar to above. There are helpers for this corner.

Makes sense, I'll check how hid_sensor_pm_ops in hid-sensor-trigger.c
interacts with runtime PM and switch to the standard PM helpers
(pm_runtime_force_suspend()/pm_runtime_force_resume() or equivalent) in v3
once we also have feedback from the HID sensor maintainers.

Thanks,
Adrian
