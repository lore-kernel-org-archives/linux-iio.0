Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798624257;
	b=vzKElXPjYEb85/PLbpA8kQx+DtNfA1oAZKDh/rvo77ChyD6LtgDBNq9V1LpE7Qm4jkc4
	 0SdJnx2udYEes3nDGyQuz0uFNOEhlDukB1sryHMk/SCi7Bqg73TecG9aYbu6dWmDUCry8
	 s91fA40k7KuehAs+r8ij/LR0419SOG21+GTYQzdKlLdtJ9b0X5EFzN//+IGRk3sF0rvg2
	 7gjIN5xAUNEZWAKIGVkxNfFqTEhW4AbyTHjCGNOLKUpynFHWYtf5HL15MDgPDe2UYgJnB
	 TMMEyfC8xLvxFZPeI7mIO6N/K6WbRq74rBeSJvpFVF67asFjeRMS5rPNwWpSu8LjBAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798624257;
	h=Received:DKIM-Signature:Received:From:To:Subject:Date:
	 X-Bugzilla-Reason:X-Bugzilla-Type:X-Bugzilla-Watch-Reason:
	 X-Bugzilla-Product:X-Bugzilla-Component:X-Bugzilla-Version:
	 X-Bugzilla-Keywords:X-Bugzilla-Severity:X-Bugzilla-Who:
	 X-Bugzilla-Status:X-Bugzilla-Resolution:X-Bugzilla-Priority:
	 X-Bugzilla-Assigned-To:X-Bugzilla-Flags:X-Bugzilla-Changed-Fields:
	 Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-Bugzilla-URL:Auto-Submitted:MIME-Version;
	bh=YGWs9eGnwrvc8Qqzp5+ljQFECnohIRGoHX0Fb2bzqOE=;
	b=vjEY30uA/IjPi7za0ssKXSl9OZkCscGUtefKIoEgiUMInWnwpP7FiRMeOK9E4JjneCFH
	 FhoTsjg2aMt6Qn5uAF+/aY8eZDMkTEaVrTxU/PjxkWnDM/4QlVG3sB5qXDvVErWhzD+gc
	 vt2PG1F8zHd7djaIBbySI7mHIc5R3Rqjrc8iQlEC7/ETocQSYtnZMpgb2Ij+EU1A4zVF6
	 Kts31RsRjsT7c9QkJPjNrRfBkbaMbyrD5R8ru7wRYaL6wqI+kESMb7puvEtIlrHUuQDsU
	 7A83hORr5CIA8+LE1RA+9aVTW8ybA0uEbO/1ySNhidOv4CB+R72bReQzExm8HEw+AHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/V+f6/T";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F26B606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:50:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/V+f6/T
Received: by smtp.kernel.org (Postfix) with ESMTPS id 7BE9C1F000DA
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 09:50:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798624257;
	bh=YGWs9eGnwrvc8Qqzp5+ljQFECnohIRGoHX0Fb2bzqOE=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=l/V+f6/TdB9LPSaNXGm23KkN8HNJKL9L7vKn5jBbkmX8GxWae9O4XZnYyk2Y+8oQO
	 dVj1PNncZJX2riyMr+q9DdFdTbVu9VLTvZiwvOgNwmSpIT0yEsf3tZIucRrQ0vUCPD
	 Bqr0KdWqqtaozorEscWq7g4aPGE4PFdVHQ02ez3Fr2GDc4p2weFxasiKJCNhpzSeVF
	 QGTkvO/++dbT6VnN8pi9RljY2im7xtXVy7thUkvsEwKqIIoOw4IH7mv1HmK0v52jYR
	 yQWS6US1xsFa6aRqAzjdB7Oww25qfGHKvgfO38ia7hzrPY6mhaKFR4QZDl8EJYk465
	 9nrV1zCMIaIbw==
Received: by aws-us-west-2-korg-bugzilla-alma10-1.codeaurora.org (Postfix, from userid 48)
	id 71011240069F; Wed, 30 Dec 2026 09:50:57 +0000 (UTC)
From: bugzilla-daemon@kernel.org
To: linux-iio@vger.kernel.org
Subject: [Bug 220678] XPS 9440 ALS value spikes
Date: Wed, 30 Dec 2026 09:50:57 +0000
X-Bugzilla-Reason: None
X-Bugzilla-Type: changed
X-Bugzilla-Watch-Reason: AssignedTo drivers_iio@kernel-bugs.kernel.org
X-Bugzilla-Product: Drivers
X-Bugzilla-Component: IIO
X-Bugzilla-Version: 2.5
X-Bugzilla-Keywords: 
X-Bugzilla-Severity: normal
X-Bugzilla-Who: timon@roehrbacher.com
X-Bugzilla-Status: NEW
X-Bugzilla-Resolution: 
X-Bugzilla-Priority: P3
X-Bugzilla-Assigned-To: drivers_iio@kernel-bugs.kernel.org
X-Bugzilla-Flags: 
X-Bugzilla-Changed-Fields: cc attachments.created
Message-ID: <bug-220678-217253-fIVRZXyhuR@https.bugzilla.kernel.org/>
In-Reply-To: <bug-220678-217253@https.bugzilla.kernel.org/>
References: <bug-220678-217253@https.bugzilla.kernel.org/>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Bugzilla-URL: https://bugzilla.kernel.org/
Auto-Submitted: auto-generated
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

https://bugzilla.kernel.org/show_bug.cgi?id=3D220678

Timon R=C3=B6hrbacher (timon@roehrbacher.com) changed:

           What    |Removed                     |Added
----------------------------------------------------------------------------
                 CC|                            |timon@roehrbacher.com

--- Comment #1 from Timon R=C3=B6hrbacher (timon@roehrbacher.com) ---
Created attachment 311886
  --> https://bugzilla.kernel.org/attachment.cgi?id=3D311886&action=3Dedit
XPS 14 DA14260 abnormal ALS readings

Same problem on a Dell XPS 14 DA14260 (Intel ISH ambient light sensor)

I see what looks like the same fault on a different model, a Dell XPS 14
DA14260. The sensor is on the Intel ISH (hid-sensor-hub 001F:8087:0AC2,
hid-sensor-als, iio device name "als").

  System:  Dell XPS 14 DA14260, SKU 0DB9, BIOS 1.10.1
  Kernel:  7.3.10-6 and 7.3.11-1 (the bad readings happen on both)
  ISH FW:  base 5.8.1.7783, project 581.7783.0.13380
  Sensor:  /sys/bus/iio/devices/iio:device0/in_illuminance_raw,
           in_illuminance_scale 0.001, offset 0

A userspace daemon reads in_illuminance_raw once per second. From
2026-12-26 22:21 to 2026-12-30 00:20 (UTC+3) it logged 52 abnormal
readings. For most of them it also kept the readings of the ~2 minutes
before and 30 s after.

What the logs show:

- Almost all of them happen in a dark room. In 49 of the 50 cases with
  surrounding samples, the readings just before and just after were
  0-13 lx. The one exception was 765536 lx in a room reading ~155 lx.
- Each bad value lasts only 1-3 polls (1-3 s), then the sensor returns to
  the previous normal value. 39 lasted one poll, 8 lasted two, 3 lasted
  three.
- There is no warning before a bad reading. The ~2 minutes before it are
  steady normal values, and the poll interval before it is the usual 1 s.
- 9 of the 52 are negative, from -464065.48 to -2082945.368 lx.
- The positive bad values cluster in bands: ~42-43 klx (3), ~85-86 klx
  (11), ~127-129 klx (12) and ~169-172 klx (4), i.e. about 1x to 4x
  ~42.7 klx. Others are ~1.63-1.65M lx (4). The same values come back on
  different days, e.g. 128620 lx on 12-28 and 12-29, and 86051 lx on
  12-26 and 12-28.
- They come in bursts, mostly late in the evening or at night: 13 between
  22:21 and 23:13 on 12-26, 19 between 00:17 and 01:09 on 12-28, 7
  between 21:15 and 21:45 on 12-28, and 11 between 23:39 and 00:21 on
  12-29/30. Two single ones happened in daytime (10:46 and 15:21 on
  12-29). The 12-28 00:17 burst started 16 s after resume from suspend,
  but the 12-29 23:39 burst started about 3 minutes after resume and the
  12-26 burst about an hour after the lid was opened, so resume is not
  required.
- The kernel log has no ISH, hid-sensor or IIO message at these times.

These are not an artefact of userspace parsing. The daemon reads the
sysfs text and converts it with float(). For 17 of the logged events, a
read of in_intensity_both_raw right afterwards returned the same raw
value, including negative ones (e.g. -1818065368 and -1335813368).

The negative values look like 32-bit values with the top bit set. The
illuminance input field in this sensor's report descriptor is 32 bits
with logical minimum 0 and logical maximum 0xffffffff. In
sensor_hub_input_attr_get_raw_value(), a 4-byte field is returned as
*(u32 *) and stored in an int, so raw values above 0x7fffffff are printed
as negative. As unsigned, the negative readings are 2212021928 to
3830901816 (about 2.2M to 3.8M lx).

Example (2026-12-28 00:19, room ~1 lx, one poll each):

  ... 1 1 1  -1818065.368  0 0 1 ...

Example (2026-12-28 21:38, room ~1 lx, three polls):

  ... 1 1 1  43021  43021  43021  1 1 1 ...

The attached table lists all 52 readings with the raw 32-bit value and
the surrounding polls.

--=20
You are receiving this mail because:
You are watching the assignee of the bug.=
