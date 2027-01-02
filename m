Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.40.29
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918797;
	b=PnbGpIIrFzqrsEwyM8GVDRttfLOzJzAtSoiLchkKnT+3roSOQSA4OZUX2K9axoEzAV+/
	 fA5Y+6evPxDtjjy+2LxhDtdKduqOhrZEb1do4s9VIQNlpoFz4N2Ovg5UzgYAqjQNuPpTt
	 u9mMdL+HYdCDRZpq6RugKjSlj7M1og/+cLmBrDtyo6HBatE6DyIcZt+wSa1zPYfS80yBV
	 663j7KTz6uJdU9+OY9h6LNwfyN7yrykr/eHuH0POPzrL34T/V5Cc3qZFeOmz2IuC+ihZt
	 SmEFh0G9hz9IXjJOVlmXf4zlj3k2oL2OXCA2m6abZP7JeWT3TFBY/VIeKRBsgazaPoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918797;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=wfui4/ZvUOi4TkcjKFru0zhsb9R6s/P6xEVdrQlgb4o=;
	b=mgC3cRO9h/MTBWC/pojlFg0WfrZL/UpySJ+KWTIjIexJcQy0aj3TPuvZ85kr+uQBkiv7
	 MpQCm11gEn57NbaQ+mBYzdnz13d0s0CCkxKGGrdVIOS9RatUAI9pi/bQ0S3B62I/YX/Cf
	 07Q/4FPzdlGTQ9sDVFie3tPEn+h0K5WimQMqUl0psr6PhiLBVie9C76fR942Yu8xfplm6
	 kW92eLafsB0DIzNJBW36/EGSjNsCaSVAqsFm4xKtya/P7mW1XZM1lpgn7GhDTGiHEtYGZ
	 MlpbcJxBfj+erlbIGwTGTbjTejiT7y2wfoAVkjsjkFoy/H2vkQZTjuD6slRIqURK15g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.40.29
Received: from 14.mo584.mail-out.ovh.net (14.mo584.mail-out.ovh.net [46.105.40.29])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4B1606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 19:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4B1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director5.ghost.mail-out.ovh.net (unknown [10.110.0.145])
	by mo584.mail-out.ovh.net (Postfix) with ESMTP id 4k1rc52xDRz7ygf
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 19:39:49 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-xs9jt (unknown [10.111.182.49])
	by director5.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 5B653100166;
	Sat,  2 Jan 2027 19:39:48 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-5ff4cb4fd7-xs9jt with ESMTPSA
	id Nf7+CoRSOWvzFQgAMIHAJw
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 19:39:48 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S003677ea8dd-7ca6-44e5-9897-8fdffdd30a00,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
Date: Sat, 02 Jan 2027 20:40:06 +0100
From: ardox@axos-project.com
Subject: Re: [PATCH v4 1/5] HID: hid-sensor-hub: Refactor
 sensor_hub_raw_event() for readability
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-input@vger.kernel.org, linux-iio@vger.kernel.org, Benjamin Tissoires
	<bentiss@kernel.org>, Jiri Kosina <jikos@kernel.org>, Jonathan Cameron
	<jic23@kernel.org>, Srinivas Pandruvada
	<srinivas.pandruvada@linux.intel.com>, LKML <linux-kernel@vger.kernel.org>,
	kernel-janitors@vger.kernel.org
Message-Id: <UM21RT.43JBQ4RJLN8F1@axos-project.com>
In-Reply-To: <cf58a87a-819b-4e4b-bf80-8ebd05cc9dc9@web.de>
References: <20270101141939.61434-2-ardox@axos-project.com>
	<cf58a87a-819b-4e4b-bf80-8ebd05cc9dc9@web.de>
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
Content-Type: text/plain; charset=windows-1251; format=flowed
Content-Transfer-Encoding: quoted-printable
x-ovh-tracer-id: 5946158886857272058
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEEVK2zOzzk2kWqYOObFs+1OOv9+2zBWiGXMcrq3BkWcg7pYY3reOoSdheWEE83qeoa7Nm/01v0zY9cCgSD9ElGRlufO+aeIHGivUQo82I7Hdt7O5XCoXTYfLpc1KdRLpS6WzJLvdT8Eiw9g7LCoGHN/J319uBbP9+qk8z/aVGQcLed13tvFc2w2bhOnjBS8FKI0nWltsDodPaLAoykL5xjWR5lsor6AJS3TTGgEwNNK9/AZCm7RYATXUyPb2SJVSBAmagU2Nh45q5AbEDcFxjzVorgt2xpHSs5GU4yYe96uunNyYmY5jtVqKgCDrvR/Lmr5TAoZZ+Go92dMo74Byh9fi6pd+xiqAZSAFzCgFV0YYjonBRmrxOY6Uof4F5QVzCMIp4hIq5y2uBbt+ohyk11Wn4PjJLz9j5MA1Z3jkaWZ5eHfN92GxkIf72X5ftpM9N8kmqFjfw5o1KPZgOnnEIaF31wzegCOs3yNZLGVkiX5buVTPbA5bgMfzzcuH0N3X5Giy3Cnnb9FGxA2v+aowCvABG/WPmric2a7yjh9NW01RgcW+Z50yFkr8bRHUX8E1AE90Fh8MSoBU27TG4pL2b8h+1+IXAKGBd6rPWcZNEv4+cTZj2ivm+NahdnZaTkLA21Ryuugfc7Bv3otn/YVlFPbAXxK8uDLOUoSfQxOMHGDg
DKIM-Signature: a=rsa-sha256; bh=wfui4/ZvUOi4TkcjKFru0zhsb9R6s/P6xEVdrQlgb4o=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798918789; v=1;
 b=d3dD0bwSttGCkUtfXfdwcgHAcHQrVfvCcBEoE5KhSML4cD28QjBUyQ+IHkK+cxD1+FjG2raa
 6UzWqze3mvzJ9Vs+5QO6KdTKHLW34cYWL77N2QfmCUPBnpXqQWqEVESdQdTyeCgXw2XkefRGq+N
 Kzn/Fxr1CUQvRJbCllA9LfMERjDly1YLkBsr3rwlMHV9lR+WwjAjfEX8eE+eLj7C2vH6W2uWSKP
 cTToucGFQjqmVIuXn+AFXNPwO3N/UbzYT2IuTYxl7EpjFCSi+eIbzB05kuGuHaw29TI+nIz0Nff
 fz7NRa8Pozv4mXHubGzY8HUS74nt7HvJveXXyhIPsQVjA==



On Sat, 2 Jan 2027 18:16:50 +0100, Markus Elfring=20
<Markus.Elfring@web.de> wrote :
> =85
>>  +++ b/drivers/hid/hid-sensor-hub.c
>>  @@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct=20
>> hid_device *hdev)
> =85
>>  +static void sensor_hub_store_pending_value(struct=20
>> hid_sensor_hub_device *hsdev,
>>  +					   const u8 *ptr, int sz)
>>  +{
>>  +	struct sensor_hub_pending *pending =3D &hsdev->pending;
>>  +
>>  +	pending->raw_data =3D kmemdup(ptr, sz, GFP_ATOMIC);
> =85
>=20
> How do you think about to check the return value for such a macro (or=20
> function) call?
> https://elixir.bootlin.com/linux/v7.4/source/mm/util.c#L125-L142
>=20
> Regards,
> Markus

Hi Markus,

Thanks for checking.

 > +	pending->raw_data =3D kmemdup(ptr, sz, GFP_ATOMIC);
 >
 > How do you think about to check the return value for such a macro=20
(or function) call?

The return value is already checked on the very next line:

	pending->raw_size =3D pending->raw_data ? sz : 0;

This patch is just moving the existing logic out of=20
sensor_hub_raw_event()
without functional changes.

Regards,
Adrian


