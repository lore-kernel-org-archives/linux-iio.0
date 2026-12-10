Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909919;
	b=b2idaYOXdVmvH1rWdnA3fbfQaBZWOVKPcERrgHehA49GtGjce5CAGtpyvjFOm7JBmq6t
	 sld6ykoBipnRgdtumUO6sq4g6418XLwabTwmL+Sal9uL/6LKF+dmKl/tdafZ1SEGSHQpf
	 cmY6W/HeNu/DbnZOehkSAxuohHexAQRlg8KfDYk7NK7leteyr4FDmRybdHG/SkGnzDQKo
	 2cuWTb7X+F8st/fIAnx6lXQxhJpXbZq+EJfdjWqbpLy0EYrgURHgs1JQ1K/91s/AYTzNF
	 TANht/8X3D5CvNFvLMstyJFi2f9AGnYr+tgIgMoB8A70DoiNYiq/DxatWqoX9ZnAudw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909919;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-FEAS-BEC-Info:
	 X-FEAS-Client-IP:X-FE-Last-Public-Client-IP:X-FE-Policy-ID:
	 X-FE-Hostname:DKIM-Signature;
	bh=1on4LnsA9RViJN1cjyl3r7R693ltKLkV6Rw/SM8dNJM=;
	b=N/J1zt1wBiEc0FU8wdZBi5Alag/vGwQX0OL9IZqZm8jUc087c8fPH/9Jc1MokVhHvjpf
	 MnwYZ3wrt7qr93ly3J9C43J0HAPwv47KzLDKn+cbfv+ObdEeZ47eSjSSwBtQANb2ALoe6
	 Iel3sKN0iNgGwghL7OboC0Sj+sI6VwLtWMZtOkDhFNTv3xxrZ5ouoTEwSZOHPMcCuMPp4
	 k3axF7i4AoMpj7bHDPi5gEJFsPFvHwZAXpz+Wu+E6bNnbCQbuqbQZ3ziNMMHl47fDL4hS
	 ZxMPgPjpzhPHzI7D4koi35CaxdqRb7gIYDZLpsD3W8fFnGPQLzolIe8RDa/CmFtU1SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=L6vZF0cd;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0B8606A31D;
	Thu, 10 Dec 2026 13:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0B8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=L6vZF0cd
Received: from smtp-03.utu.fi (smtp-03.utu.fi [130.232.207.30])
	by fortymile.utu.fi  with ESMTPS id 6BADc2F4026154-6BADc2F6026154
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 10 Dec 2026 15:38:02 +0200
Received: from ex19-16.utu.fi ([130.232.247.56])
	by smtp-03.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jaakko.ma.koivisto@utu.fi>)
	id 1xbeLR-00EMXY-Ur;
	Thu, 10 Dec 2026 15:38:01 +0200
Received: from lorpotin (91.145.105.139) by ex19-16.utu.fi (130.232.247.56)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 15:38:01 +0200
From: Jaakko Koivisto <jmatko@utu.fi>
To: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
CC: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Jaakko
 Koivisto <jmatko@utu.fi>
Subject: [PATCH v3 0/6] iio: chemical: sgp40: add functions for serial number readback, self-test, and heater control
Date: Thu, 10 Dec 2026 15:37:50 +0200
Message-ID: <20261210133756.1122466-1-jmatko@utu.fi>
X-Mailer: git-send-email 2.56.1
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
Content-Type: text/plain
X-ClientProxiedBy: ex19-14.utu.fi (130.232.247.54) To ex19-16.utu.fi
 (130.232.247.56)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFpdSAIJCQMDB0YFCUYDBwEeARscBygdHB1GDgFIWUhZXkgJAygB
 HEUDBAEGDw0aRgwNSFhIWkhZXEhZW1hGWltaRlpYX0ZbWEhQSFhIWEhdSFhIWEhYSFleSAkDKAEcRQMEAQYPDRpGDA1IWEhZXUgJBgwRKAMNGgYNBEYHGg9IWEhaWUgM
 BA0LAAYNGigKCREEAQoaDUYLBwVIWEhaXUgEAQYdEEUBAQcoHg8NGkYDDRoGDQRGBxoPSFhIWVBIBh0GB0YbCSgJBgkEBw9GCwcFSFg=
X-FEAS-Client-IP: 130.232.207.30
X-FE-Last-Public-Client-IP: 130.232.207.30
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=from:to:cc:subject:date:message-id:mime-version:content-type;
 bh=1on4LnsA9RViJN1cjyl3r7R693ltKLkV6Rw/SM8dNJM=;
 b=L6vZF0cd2c5NSmYGgzmbwE+GGlx3H+vbwltXL+VfFNEiPWajSbU+d5Gudu1tgiJBdTwT2EKArUWh
	qKsmz8FiF/1zT5Vi39H20zYym0LgcanjPjaSJNNWXktFM+oRJ+agbGyTKNHn6cJvlmAvktn48rmE
	Rj/1l/dYDW7X75UbYGovmeouxdgvxojduppripZj8klh+sAuBPdqSGVewGokJ0WGAmTo9XiKEjOr
	blBafDgTqJGuj4OUIOdUMgJoTIuV3e42S0TyFJKwtLFntQudNRL+SSUuKerPw5J9Pl2RxFdw6B7x
	dgMEChMWoUehfdZ2s5+2GN/7X1BgD6F56UF5Ug==

Add commands for getting the Sensirion SGP40 VOC-sensor
serial number, controlling the device's internal heater,
and running the device self-test.

Replace the manual mutex_lock()/mutex_unlock() with guard()().
Simplifies the locking patterns, making it easier to add new mutex-guarded
variable 'heater_enabled' in patch 6. Extends the lock to cover i2c
communications with the device.

Include missing header files as per include what you use principle.

Fixes issue with converting all i2c errors to EIO in
sgp40_measure_resistance_raw(). Included in the patchset as it was found
due to reviewer flagging the same issue in the v1 patches.

Changes in v3:
- Included missing header files. Separate patch was added for header
  files missing from the original driver, and headers missing from
  patches 3,4, and 6 added into respective patches.

- Added Reviewed-by tag from v2 review to patch 1.

- Use local dev variable instead of data->dev in sgp40_get_serial_number(),
  sgp40_turn_heater_off(), and sgp40_execute_self_test().

- Use reverse christmas tree order for local variable definitions.

- Changed back to use dev_err() instead of dev_err_probe() in functions
  which are not called from sgp40_probe().

- Use scoped_guard() instead of guard()() in sgp40_calc_voc().

- Added blank lines around guard()() statements.

- Fixed missing newline in sgp40_turn_heater_off().

- Replaced unnecessary sysfs_emit_at(buf, 0, ...) with sysfs_emit(), and
  'if (ret < 0)' with 'if (ret)' in serialnumber_show().

- Split several long lines (checkpatch warning lines over 100 chars).

- Link to v2: https://lore.kernel.org/linux-iio/20261102091258.247402-1-jmatko@utu.fi/
- Link to v1: https://lore.kernel.org/linux-iio/20260918134019.1101308-1-jmatko@utu.fi/

Jaakko Koivisto (6):
  iio: chemical: sgp40: Do not convert I2C errors to EIO
  iio: chemical: sgp40: Add missing header files
  iio: chemical: sgp40: Replace manual locking with guard()
  iio: chemical: sgp40: Implement get_serial_number-command
  iio: chemical: sgp40: Implement execute_self_test-command
  iio: chemical: sgp40: Implement turn_heater_off-command

 drivers/iio/chemical/sgp40.c | 270 +++++++++++++++++++++++++++++++----
 1 file changed, 245 insertions(+), 25 deletions(-)

-- 
2.56.1

