Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797162409;
	b=5YdX7xKUCNZDAiTrK1tj1AI+oUT+WVUFkYs7Y0u0x5YsV5aSbthLLUweklc47yox4j5q
	 +iE7opbm5ArRWZEWPMjUIrwymHVoEmQJ2Q3ujNBkBLOczedu0G5w70u474E92aCLP4DCo
	 uVmg1xBPWMWlH3IoFugvmb6bHEsSY6MqcCvAMQa08T40lxWg2yRUSAIJehktWi+IwmhDz
	 6+LPkItZTST6Rf0NAWZNNvNupOtEBAAg4VrBBYOi0Ow3HiEQ5JtsoBdfkquJl9nFSHja1
	 fA5uu3qHoKldme3mNDq9J/46y6jwBsCaJ7kzk7e7IQDMOHxqjmF1QEwkRCkMJU4fkqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797162409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=oszFAzx7F4OLBKkC0RHkwuhgD3+kZJ7q3ZpTpkh/PYI=;
	b=TCJxBsSTiaQSpjLz96K+QrcAVqHJSF+oaFdd+4INEFudQQVfBOtnnLslV6Zljkyk6znH
	 SJNmC6IQPU/Fo/I3NKOtqfaW/0TYORLUlLcRlnpXGV4gtaQD3fFl/WUakTPs6S5pd6+Dj
	 s0/bW7uEzZ+1VlIwrivoTU7ehNauYa32Kf4vntQd/AbI9rUl1okjryUrrFWQPPbzZLPcS
	 AIzkwzqulm1AmvibAXYPD+4w+4er+3U1zAwmSlJNYsm0dZVQSd2i9F9vektUYzlhoLHky
	 C1aNaNR6WC2maXT8GP9NotfQOTl56DKQU25nE7E7OLfitiGFbLqcZbgpYYWi/P+/NyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUDwYvF1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52105606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 11:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52105606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mUDwYvF1
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so2574274a12.0
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 03:46:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797162408; cv=none;
        d=google.com; s=arc-20260327;
        b=l5QEg/zyAYBmfYWSe+BX/wl9fwjrfuym9rokRdPXU78/t5jFatruxtmo4Ivp8hHBSe
         62Oms75rA/Yl8ISgxE/FGZh74xuErZtFPnVZYMnsYfsZ8jmfseHMd+1PD4bLmE/kXwsm
         r/b+Q/IYXK5VvSaf9hSv1yDXHqQztWW/MTKiK/u621Vns/bgzzb1Nr735Zh6i8xfuuFQ
         TG8uNyw8koceVdpLGopgX53oNO7EPNo5BPkQwYjMYwrphuhH5K1TqVZAOWJomtG0BcFq
         aTMXzzR3KdfwOXuQ0nJs1kulGfdAzatEFId8SG9h1Y8neIZEkVd8GbvqZA49mHvw5GbD
         R1XQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=oszFAzx7F4OLBKkC0RHkwuhgD3+kZJ7q3ZpTpkh/PYI=;
        fh=U6mMS8/1IMrJcgceiDvUNSmUjQ0CRZ5t21h9keVinWQ=;
        b=deIQwiMgmYIBmm0eW0OVtRcS4yopzkNfra5IiWIuGtp+ASY+gwy9CoQALosZW7D6A8
         g/63OYFqtaLqXLmliJLn0hYF9FK7r9Imy9+LV7fjxtC4wyHSPnBODH6v8cL2V85KhA6K
         XNQK2wKCjRppqc0snQO/5iyxx2hdE2VgQMM5trqcbPwb/alqbDFByRoHmhuxEZx9sFDd
         NTz4AzcFTdkDq6STA8frn3+b4ewMIsw1q/OcSzBTDEN/gvOMN+wdo3btFjyIngToe/X0
         hDwLsIZ4RRAwvJEEQkxfZpdHVEtt3EsLdakCXdjsRfOtGsq3+uS7xqTEl9hjh+j8wRdr
         mDYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797162408; x=1797767208; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oszFAzx7F4OLBKkC0RHkwuhgD3+kZJ7q3ZpTpkh/PYI=;
        b=mUDwYvF1fF9vZqUBdyYBCqrrbQggkqo92+R6df7OTG7JOYiH+RN2aKeexugutSmbRr
         PH0cPXM+M4/TAs01btWcPfNhZ+BrQf22AYBaHyre8sopKv4LKXZvtrtPMhEP8RvfB0Rm
         wnArCfq5pvBjngcrfP/A0AmXObmxmHletxBOEAfyjaSzVpIpyNfJ2yule9jayQfTjvgk
         9ikaCWf2OVF0IMmwZh3xV28likPuxRJfSQXKNZ996hSh1lIqKg5AgaNeGRxgV8hCxICC
         TvPOzVrgnUHehf4JOzyd4dKlCqXfROCAu2g+npZUlFhbEUD+6RcL07BKlbRfaomjIapR
         4yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797162408; x=1797767208;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oszFAzx7F4OLBKkC0RHkwuhgD3+kZJ7q3ZpTpkh/PYI=;
        b=eXlBJbnv3htvsmzEhmswQH+p4igTmD+q3r5yEbiR8H1AvYnCpct7sC8m3lFGvGhJQS
         Osa66bkYh1nAeDQV8N2dSAfQvtnxRqxgQbzJi2O9cjGwY9+jySifXWEp/n7fe3JhwuD2
         LqvYStM7HYEXLP/37w11xgrCuasNdR5XO9N+fjZY0QZgGeqLMXYJBBzhd4QcbVudtspL
         tdMDQQ8yzY1ZcF6/t7hD8z4bu3N2W9gqdqOlH95BVXBJ8u7USBKJHC7KqBFNvnPN5pEm
         jb1vGBWp/2oyHNM/3uhWNszQ9J5P4HSJdtQc0fYW91QSEd7lDqQb9r+gcUboLE05N/Ib
         L8GA==
X-Gm-Message-State: AB4q+uGrAcx4mKtObIzEpXBq2HRpgnxXDWHgZ8K54fl2in8HjNS8PRd0
	2T86dl/yZ8QpNtOg159JU+F2LJbo+cPK8tjcK+aSbeCNPHe9zzKcaQhP1mv1XiO49saLLxbqgek
	q4Q0tpC9rAPC3Qi2SKjFNgGl14pnDbOg1nn2fO9SwtA==
X-Gm-Gg: AZFdTZdzebtiYSvmzUCJM6EITWrNya50TNfx7TCrouNaCsNhQ9Ll5WWr6vU6Kv+Xbpb
	eDAKi9UcJBJ7T/zQsE3pUAtlC55lz5+BT90W+3SSOM2BLEyx3HlbDqDA7G8xDptb3DJCXEUIm47
	DYr1buNNG/SGBFj7wqpcF9kPnM0trfORAHeQcX6q+BPxoJ5SZvYtSrLXLuenkYQpzcY/bJSvh67
	wBs1Z12rRZZ7fAla+yHaK/4Bwlztv9d7MNmgc752DrTxfU2rjeUg5SPJB1Gv43ZXQN/lL53WaHS
	PGgYC+RrB9T+GnXY/g78a8qO79poa6IEBRq011qg9mWVxoKOe97UEvIgOoZ3IxMo3s3NZDeu5ws
	mZiVEiG31zCWpcrk62KR7b4tXB6JnmB3PHR6rhp2GEaGWxs0SvfYGKZ/+YH8VfiPK2E79qd59rU
	XfcnilNeu0Ogxy4PrmSn7PrlOIfsUN0+Dl5Mq6S3t59A6GXxKD6PHmjlPnYyhzTkEetpw6jw==
X-Received: by 2002:a05:6402:5009:b0:6be:5c8:cc6a with SMTP id
 4fb4d7f45d1cf-6c3c6f42819mr1538468a12.35.1797162407501; Sun, 13 Dec 2026
 03:46:47 -0800 (PST)
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Carson White <carsonwhite060@gmail.com>
Date: Sun, 13 Dec 2026 20:46:35 +0900
X-Gm-Features: Aa3M54oCp-9arrB65i0iUQbMENgONw2tR1RSDuVKduxZbifi6f0IUL5RRpLTkag
Message-ID: <CAMrKeeEj5jF7LRTv=pjne-viErJL_P6UPM3avHE1V9bsW1DnVA@mail.gmail.com>
Subject: [DISCUSSION] iio: afe: rescale: Positive val with negative val2
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org, peda@lysator.liu.se, liambeguin@gmail.com, 
	and.amer@gmail.com, andy@kernel.org, dlechner@baylibre.com, 
	nuno.sa@analog.com
Content-Type: text/plain; charset="UTF-8"

Hi all,

Andy suggested discussing this separately [1]. How should iio-rescale
handle a source scale with val > 0 and val2 < 0 for
IIO_VAL_INT_PLUS_MICRO or IIO_VAL_INT_PLUS_NANO?

Take (1, -500000) in micro units. With unity gain,
rescale_process_scale() treats it as -1.5, as its comment explains.
__iio_format_value() prints -1.500000 for the same pair, and
iio_multiply_value() also treats it as -1.5.

rescale_process_offset() adds the signed fraction to the integer
part, so it divides by +0.5. With a source offset of 1 and a
rescaler offset of 6, that gives 13. Dividing by -1.5 would give -3.
The same discrepancy occurs for (1, -500000000) in nano units.

For val > 0 and val2 < 0, I see three options.

  - Leave both paths unchanged, keeping the discrepancy.
  - Use the same sign rule for offsets as for scales. This changes
    the reported offset from 13 to -3 in the example.
  - Reject the pair with -EINVAL. My v4 [2] proposed this only for
    offset reads, so a scale read would still succeed. Rejecting it
    on both paths would also change existing scale reads.

Separately, iio_str_to_fixpoint() encodes -1.5 as (-1, 500000) in
micro units. The offset path divides by -0.5 for that input. We can
fix that case without changing how we handle (1, -500000).

I found this by reading the code and have no hardware report.
Does any source driver return a positive integer with a negative
fraction? If so, what does it mean there? For now, should I limit
the fix to the encoding produced by iio_str_to_fixpoint()?

Thanks,
Carson White

[1] https://lore.kernel.org/r/ax6ArhTYC4Wnl24j@ashevche-desk.local/
[2] https://lore.kernel.org/r/20261213041557.180-1-carsonwhite060@gmail.com/
