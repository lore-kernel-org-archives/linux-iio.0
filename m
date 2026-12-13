Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175184;
	b=SQpRzxirfxQObtvhaa6bnDPXzE3Vi835Pk4mre9ikPU5DdAnRfkA9ofhLnDGFYUB4h9N
	 iZ+qTexJNRulJhqgpUq6e896oZ/HDoqio0AtvyI8t57KOGqcgkxdcLtjUWCNWVahsWdsW
	 ZNXfqISfvBkBR+mU1y5N82Jt+OcOOv0K16WQLy3nQpoEEIJmqJcqYFWSq79Vw9QwI1IV+
	 3mw0BBjadfAq2uJXkrSwKeTVW85Cp2Ubi6XKiYphzwE+4s7wUZ7yGoGPVUMC2ikrTmlK+
	 iAbfUOKqYAvZTEwYR4kP4iQGBmdpNVqzN0QQSm2x44KoT/UFduusQVehjKG+uIciq3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:MIME-Version:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
	b=EIxcGzT8dL+jkpwMMlqkv4EStnB35YBP6gtZ4B5ZSgk7mujM0nZj2uUyiaEeq4MF9VGp
	 QB0Rr7gyGsyHcN7JFJl3eRJ87j3a/VOPyrFcmANUUAOwVBkbVOCXqxYWSnkxVnWlfmYJw
	 OEjgm+8Kg1X3toRWKHG9BL0bkq4IHndnEUIoPQF74QlFT4MJRenj/++pQ8RKF9uOSfmYr
	 37TkvvQz9Rd7cGLixzwA/9FHwHa/mNXn+YytHhirxIO8MPI9ENcB3+4Am9B2znMtvldF9
	 TZ7U+FzUX+ajxHElLP/mFoHHihvpmVzT3tfvIaWjZnALTH5jSIvcG8tpHU6HJsfjsjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ3lELLz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49EA8606A32D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 15:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49EA8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XQ3lELLz
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c559cc3d4a9so412549066b.3
        for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 07:19:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175183; cv=none;
        d=google.com; s=arc-20260327;
        b=m+LfyNo4A7ADf1kBzNWepjMuLxzmACry4Q95vxpYlt0h34W8W1Q3nXMS2T9SZHyGQ0
         aVEJ3RSrR2KZzC9+fBxjfaZvvnbRNYW6eV5kGai5Uep3FYejf4ROtGhNS69nvWYAyQWc
         vmun8r9V3UnW6ri2qwMZE8qNs123Ea2FOYEPpAj9FHhKrUFR02EPCIZlIFTSmTFSGPDK
         /etxf5+d1RCB54IHo6i7NkdfetE+5khnjCEdk9ddncOFmimfOZY3KeYQJhkiWg8AeJS3
         8YL7R7bUI6PSy1x6MQ7xOU2TjATbtoU5f5q5g3Fre6uE6IYcjrwYs7LaqwjWq11523tt
         69Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
        fh=0NSmL5kzp6piGxzieGiNUaOuR3HG4W01eX8gNN2DWR4=;
        b=fH2ipjqAQTl+qmIqZwRS7dx7teuQu9id0hsZm3tVumnITjh6Y9oPHCiUbaKIbo/xmH
         H6o1kmIPloPF+1XjQVrw9GAp77Oe1ihctcL2waN7uSWZP1DLl4mKVuRAXz6ITEGKH/PZ
         ihoImOa13yDDx94FBAXipPDSZcOrJ2G0O7BDeKph+q+p2h+Y2Qt9898VbTsajnig/MO3
         sV9jrccbhJUJ8ilGtBUoSiIyFF+kqHp29LUEdzzZtu61srWXwYl3CqDVS678erJL0OAL
         QXd7Ti9AArlxK3LYjTd4QX2p4lTL8FlwJN+FlZiBR8r/dQdtR8XjQ2AseHSeOv3/5LxE
         0v0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175183; x=1797779983; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
        b=XQ3lELLzo7X4QyNBoMf+s7fXe8LFPedEJE/Q8LeCwkBPa7/Mv6LEtwC4bW7WVPk72Y
         M2ad1kiDdMGGl4TAbBuwX75dpUJ3pqe4pNyaYWu3ZS9uFFPrPiJJ3sznt/20fpCUprj9
         K+kyVTgW/njSX26TXkWjTj37Ujv651t33oUGoHLULbwHaC7L/oyatCRj6pGn06YH4bmD
         k0/3seBFfRMj4dZZHMdeunODyukgtk/TpYcsSgnPtT1RjWWoZF0Xa2LpVituB3UFMUTc
         lD/pFdknB1FWW3T4bj+/N/MYY6xwVHQtjpByR5nxdoVb+/vb5KqndOg34x8khuc24ydr
         lbcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175183; x=1797779983;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I2vsGA8EzjxunephwgLE/6JtUA3jriU8jL0r2I0fouM=;
        b=E/vHz/97t3X6luwYNW4SmPJb34kVttB/aiuieRES9m2ucpWUG2zuDn7YcqmMyNkpDw
         m9nYhPGRnKdfRmUSSTaaVb40BO3UOnS9Pr2NX9vsI1QJ2pLTBzNQo62CO1zNsLel+90z
         IV7d1hxC44EufgQtXskdPr2d142VA831C86deI4TsLefBOL52dAUebHF+S1Cn3OualqJ
         eqwkd99fqWrYh3tmqddUHguKrYjUP/LxoWRbPOzBxWmWZaEoZF39DgITgi4zrOTlXxVL
         jDDNNPy3w+ot9lVCCkLIVPrS8sqCiC6WCRtf0t6zY89WEykX51oq/aeo1iynt5WaEX7x
         d2pw==
X-Forwarded-Encrypted: i=1; AL+hErHUSaRa41vQ08p10P2B9u3XkmGghMiz8c90vlmyLMGM52+cKjaDxBvj//U7V5YLqxs3Bn8Un+rFT9o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFOz4MLm9CmuTWfj2PTeYdRl73IacIzlmorxD8kDRBmf7Z8hmWA
	5+OIj9XQw8cGbSVNCRC1g2crCnwEY/pKzTdSQZCdwBTR2luWbumKA/tHvAbZ5LN2xxbdSs5c1at
	4K0RbvTr3yzR32M+hkVK2EfPa3PjRBZM=
X-Gm-Gg: AZFdTZcQ8n9cwPn+lXWm+nTD2gdrt/G6M+M+gF41HV6uZ38CuiE9uCoHbo6qBzoezaR
	YI7Icsi3XZhtKbuMlKGxoaG4T2JR9JAhmSS4736pwRNbVgj3lmT7Q5V+QBGZ8qY2FAdDZcTR5x+
	wFrbRJ8DX2eGFzF/g1p9h1X0R9MTYjReF11LK8SAsq1yk61P4I+c8vTG55iCWTBdD8lv5wMhb+R
	NDkVLNiYcwwXb9REMtgaBAsMEygp16vNhrH2ZDNjrK0Q47GibHpBErPFHRSSgP6oLixZr2ieTLY
	l10M712Wf7W2mATTgvZNZafzSOc3S7c3Qr2kFG0Zq03IuPHr1yv1CmF8PFkbjflSlklT+jATQxO
	RQdTTaQVX2kHD0HVySPjfeTUgNi4a4/54
X-Received: by 2002:a17:907:7290:b0:c55:8652:d131 with SMTP id
 a640c23a62f3a-c55edd74bcamr235820366b.10.1797175182606; Sun, 13 Dec 2026
 07:19:42 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sun, 13 Dec 2026 07:19:41 -0800
From: lxldev.contact@gmail.com
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 07:19:41 -0800
X-Gm-Features: Aa3M54r6quXMtHYe-kMtPjfjlLR62M6mI6sHze3_UmbBnqaGLAo8fYQnrYErLAY
Message-ID: <CAN0v7Ap1dxQjPTYMUf=kUWXuGUV9+kDcsMsug4xOROe5C1wKXQ@mail.gmail.com>
Subject: [REPORT] Shinetech ASUS HPD 3277:0059 also affected on Zenbook S14
 UX5406AA (PATCH v2 0/4)
To: ardox@axos-project.com
Cc: jikos@kernel.org, bentiss@kernel.org, jic23@kernel.org, 
	srinivas.pandruvada@linux.intel.com, linux-input@vger.kernel.org, 
	linux-iio@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello Adrian and maintainers,

I found the December 10 v2 series "HID/IIO: Support Shinetech ASUS HPD
sensor and harden hid-sensor-prox" and would like to report another
ASUS model with the same USB device ID and similar symptoms.

Series reference:
https://lore-kernel.gnuweeb.org/all/20261210184910.14167-3-ardox%40axos-project.com/T/

System:
  ASUS Zenbook S14 UX5406AA (Intel Core Ultra 9 386H)
  BIOS UX5406AA.310
  Arch Linux, kernel 7.3.8-arch1-1
  iio-sensor-proxy 3.9-1

lsusb:
  ID 3277:0059 Shinetech ASUS FHD webcam

The proximity IIO device is associated with USB interface 3-5:1.4, HID
device 0003:3277:0059.0004 and HID-SENSOR-200011.2.auto. Its name is
"prox".

Observed sysfs values:
  in_proximity0_raw: 1
  in_proximity0_scale: 1.000000000
  in_proximity1_raw: 50
  in_proximity1_scale: 0.001000000
  Both proximity channels report sampling_frequency 10.000000.

During an informal test involving changes in position relative to the
laptop, the two proximity values remained unchanged.
in_attention_input changed from 0 to 255. I have not established the
meaning of these values or measured the firmware's presence threshold.

udev sets IIO_SENSOR_PROXY_TYPE=iio-poll-proximity. iio-sensor-proxy logs:
  Found proximity sensor but no PROXIMITY_NEAR_LEVEL udev property

monitor-sensor reports no proximity sensor. The separate ambient light
sensor is working through Intel ISH, not the USB webcam.

These observations appear relevant to your patch series, although I
have not applied or tested it. I am reporting the additional affected
model, not providing a Tested-by or asserting that the series fixes
the symptoms on this hardware.

If additional HID descriptors or raw sensor diagnostics would help,
please let me know.

This report was prepared with AI assistance; the logs and observations
are from my actual hardware.

Best regards,
Eser Kubali
