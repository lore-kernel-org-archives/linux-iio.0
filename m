Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337793;
	b=YYOolchH2ZKPJFSQAZr/LfjUDUbO6f4dfRktJblZCuBLbGdkXPQI4ABGmyw7kJxp1Nev
	 QiBeQU+c2Qdou2AwpFPTCFnuhcpHdFOgZUgfQPH/li+8+e4HaHs34eUDP159MGQjmnXTY
	 i7Tm9wnqRAD+NBX4EqJL9h43twVdZOmmTgoWp5DY4gefCxVH+4sD2mp0sq/QfhyK+VZZd
	 5qY4LS5nHqa+keor23W+m/F+N3kNwPJCU3UzFrbik14p1RRajN20ZYSe/xarqnztfaO/T
	 MVu84GSVPwwvwmNoIMF8ik+kGXvQ6IbLU2X5EniUg8uWRKembWFhbeGoOXu8ZejmjRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mwnKEWcpb94eYKHj83eHeHJPrRd11zhmreNyq/oQMuk=;
	b=yhCHY4ZPcaLI9GhqNvt0ecEGg2chP9WAVOdWjk2y1mC8J84NiGiEHFb8PJNKWnlyprAF
	 YQUMEQ3zXOM+5KGvhkeJwxa1n8VvhmGy+8sfnA4i84A0Q8m8Fv0ODQ0wuJVA/9h58lyhY
	 PLQ0nkADT34YaNmd01smysiAZ+o/RN6AtjpBXLxhaEb7ccRKIzgBog1c9PgP7UYPei+/J
	 mWQ64nlStdiU2wupKuvGPShh3oNYlfwoFDhhvEMd1KfW306RTUwSlsDcOYC09xDE471M/
	 pkBmrXhoFqJOQ9zEgbQIZFtudDbP5SHD0CqaDaMlKmNC+U61LIHYmFZP+JhvOzhPzLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=teslabs.com;
	spf=fail smtp.mailfrom=teslabs.com;
	dkim=pass header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z9r5BdUF;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3C9606A31D
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A3C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=teslabs.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=teslabs.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=teslabs-com.20260707.gappssmtp.com header.i=@teslabs-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Z9r5BdUF
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-48e47347279so521577f8f.1
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 04:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=teslabs-com.20260707.gappssmtp.com; s=20260707; t=1797337791; x=1797942591; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=mwnKEWcpb94eYKHj83eHeHJPrRd11zhmreNyq/oQMuk=;
        b=Z9r5BdUFX5UpBJdQ4+UQEOBgpxyPke68IKJgQHV20VapY+r/1GaINU4DoKtE68sYS1
         WRHonDqLJwMaUYo9VYkemzWdUUrbK72EVwik4yGcpJ12o09M8m/OUuQLQCtpD+CLwkgN
         CpDYm89cVUUYmZ0haOEfzfoklrIFzkWQyg2z1EKz5fWS8kjRAUIZV/bupxm2i8HpyY8h
         o2NxI4g/Z5mnbD73FrWTxWn4/lyESjLDpjOPmWGo1gl0bX2JVvwifJ2VLZgDQ26rxkEh
         TFc6zMvDBk8GEc03KtgwtVWmvcBKeF3oXUPu9HLfE3ZmpU8uuYHcH4apQGhF3ooCDUvN
         831A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337791; x=1797942591;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mwnKEWcpb94eYKHj83eHeHJPrRd11zhmreNyq/oQMuk=;
        b=ek0YWvms90D+Z5EhvHmYKIQwZ55o2g2ofaSDnpK1GYck5dNgw+rXaAcMjxaPafR9LW
         cFXBakUmNEjXucSq2Be2FjKxsA/8p+oGp+1PK4cJJknI1onLDklWw5GX3N213YEQCzfi
         Y46362U5CE3kjEmFGhhdggqdrHQbc3qSXkl/2QBFSlluy4Xe4IbD1go51A1tWjSS3Gev
         +v2GSien349ogmODugzZb4ldddSbthIsdtc1QoTXO8Am+wUJ8thp1/GReGydTN+K+Gtv
         ZPCBk1uTr8pkQsvhDsxsBDTsgp0wLwGtCQo4ws4JabdDzUsI8p079T9FpDvlBSK3EaQt
         nvlw==
X-Forwarded-Encrypted: i=1; AL+hErHHjDsqrXGaZENIwZ8bock+SVmLPZb097W2ymqW8hlal7R03/KBCXC0SRmDzHcVeLoRC9+sU9cRfPQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZtTjXj6FWTBMN5FHOYitEi84LHoCscgAycZqaQc1FN89O9NAS
	BPN6sf6eTmI+MW46V14po/NkWQhhR5bsu/+56U9sKJITx3bJsqKVCym1CILtjk1r8gY=
X-Gm-Gg: AZFdTZdMpaGsdf3GHH4/YjdvAc1rPtAg1Q/Z1LcJLVWztRRZXDvJkw8j7HSgUi/j58U
	8k6kP+oL4XavALOop7McoqHvQ4rFXv9oXgfOl1oHFpqTPY6Y77oz+rkfaLfGbjJBQmssAKXPdAk
	eYeSMNwpCfqgJTew17Yu1PGmXUdaQ5Mhs4632q5DhALOLSpwujfA0nKUuzqb2eZtMN9wcbHSo7Q
	cKX6VEvatJdrUKuWgIvYK0c1wrHAqyeYeWqB2UOCjlGAbqEhXl6X3GR+ZQ7jrCUT+5go9Kdt3zb
	UnOUooGUQT3i3WmWewBy45TE0i3G43zmfR5OaUEuE/h/wT9/xXvAjcNr2MraheFg+y/wHGSSAEr
	N0hsoiwxTqO25De0+tREVh0dFDbwxfnmtTS6BE/cYa/uKM32MisN33EAs+QwPIXhFwNdhYorLFB
	auodVnKZdAg2bj2jz9y+AKvMYoJAJAm3x6uFbRjEsQUw+tJHwzt7q8rI6rUtYsmzkE4sKwf5pzd
	XBEnvln3+6aGyO3FXFNwZ6atUtyZ/c380JLT5c6i6yuRzKeSmsg0ETyl4N4qZpK/aC9jp+gxB1Q
	kXTnSJDdQ2ptd5twocEyD0fzblILn+rQDxxkBL5d/EJA7XZykpVKXY85O20BIhj/gydEj3+/bng
	mJx/v1haQUAf8HqnhbgqqSlPYFOcKzzM=
X-Received: by 2002:a5d:5c05:0:b0:4e7:365e:2819 with SMTP id ffacd0b85a97d-4e7365e28ffmr11007531f8f.26.1797337790484;
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
Received: from localhost.localdomain ([139.47.122.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e97176e7b5sm2344923f8f.20.2026.12.15.04.29.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
From: Gerard Marull-Paretas <gerard@teslabs.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] iio: magnetometer: mag3110: Mount matrix
Date: Tue, 15 Dec 2026 13:29:46 +0100
Message-ID: <20261215122948.81882-1-gerard@teslabs.com>
X-Mailer: git-send-email 2.45.2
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

Boards may mount the MAG3110 rotated with respect to the device it is
in. Patch 1 allows the mount-matrix property in its binding, which is
also used by PebbleOS, where the need came from. Patch 2 reads the
matrix in the driver and exposes it to user space.

I have no board running Linux with this sensor, so patch 2 is only
compile tested (W=1); feel free to take only patch 1 if you prefer.

Gerard Marull-Paretas (2):
  dt-bindings: iio: magnetometer: fsl,mag3110: Add mount-matrix
  iio: magnetometer: mag3110: Add mount matrix support

 .../iio/magnetometer/fsl,mag3110.yaml         |  3 +++
 drivers/iio/magnetometer/mag3110.c            | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)

-- 
2.45.2

