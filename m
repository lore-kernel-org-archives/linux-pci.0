Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.67.36.66
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796333919;
	b=rMCgnBbpabMtZCj5h6MOOQM0pw7WwKdB71/NcCAarj+lX6oN1FSi6MgAFSjAFzKUv4F5
	 TleidfWnLMZOLc//yqxQ9pt3Pvkz/lZrAGsrrQ9mBUL1ljK926oPaUuP6+yHY12xb70H8
	 HNUhw58iOFWm97C7lJZPPOFxsxeoYG0opQjPJwknlnjK6/rPoaQK9QAhattbGOJ4orfu6
	 faRodU/8+3vXFrFex3haCpZSeehmHVc9M3x1VCHpyq8oyBUtrgm5gQPayOPokDhgqj2nW
	 ulYReQL7rciX9+8XLk8HEEcb57wc9/y+icMoAShOw2jHdkX+CcyesZMxHpDRYgVoXgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796333919;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Developer-Signature:X-Developer-Key:
	 Autocrypt:OpenPGP;
	bh=sEE7EfRDOSyJqsWWJPZ66uw6i3ULzcO7vP+ULH+mU6s=;
	b=ZgptKHfgdPEEefHJPJk4D+PdtRg61Y3pHwIT08fnXkE+DjeRXlLSyVRLEuZEBkY0Q6eP
	 zUXSM1RPZO4SOquzZuL/7NeXnUZHarfacaZxEWKrcMBBE/mM1vS4E2smqpZAn7AH70uvX
	 0Uc88HhXqkA2q6vfxUQzoi5TBTCBbtiZ/Blay+lSrDaqJvYUhpbLRdRo0vPWPMRNbnqNp
	 IwSX77RUuimdkQ2mHu4VUVTaflmVdr51AbCQP1ngdLrWMT91bW2H6M4LNbkHMvEHHOS1h
	 Bd5p/a665UDd4atCROpe/9B5jq7gzgGDlUWQYDy5ZlXkcfj+qmpdOcKzen5wMVgq4DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=posteo.de;
	spf=pass smtp.mailfrom=posteo.de;
	dkim=pass header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kXYUP473;
	arc=none smtp.remote-ip=185.67.36.66
Received: from mout02.posteo.de (mout02.posteo.de [185.67.36.66])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8B3606A32D
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 21:38:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=posteo.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=posteo.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=posteo.de header.i=@posteo.de header.a=rsa-sha256 header.s=1984.8680eb header.b=kXYUP473
Received: from submission (posteo.de [185.67.36.169]) 
	by mout02.posteo.de (Postfix) with ESMTPS id 462F7240107
	for <linux-pci@vger.kernel.org>; Thu,  3 Dec 2026 22:38:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=posteo.de;
	s=1984.8680eb; t=1796333916;
	bh=sEE7EfRDOSyJqsWWJPZ66uw6i3ULzcO7vP+ULH+mU6s=;
	h=From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:To:Cc:Autocrypt:OpenPGP:From;
	b=kXYUP473dOcxZ1hgQcSS9WRi+uoWZO+8j+8csQQnlqnyPPfLth9awQDNbiemQyV5U
	 A6Z4JdtCWzuLuZMK/ZhYMMuvqCyyqXyn/o8tuDay7/MdfCD5be1MnsqwVmgylomLfp
	 MfZaX2VFkUOaTKtQ8cY7/9ZW3PXDMUHDaG6hLu6pHfhtPvy1Fr4Vrc2Q9TMya93kCN
	 GHCH9Cx7VqIDpd5mhCcgLBBu+PlW/WGRCd9wnRM5tfyiFuOhzsmCCnJfHiQW5ndoga
	 9nJqyEBXufaYLyDIbj176M93ApnKG13iaDSNvJ0jzosUJuP+i9p1DhVaGsiW3m5aig
	 B2pvs04DhAGhg==
Received: from customer (localhost [127.0.0.1])
	by submission (posteo.de) with ESMTPSA id 4jgSfw04rdz9rxF;
	Thu,  3 Dec 2026 22:38:31 +0100 (CET)
From: Markus Probst <markus.probst@posteo.de>
Subject: [PATCH v29 0/4] rust: leds: Add led classdev abstractions
Date: Thu, 03 Dec 2026 21:38:35 +0000
Message-Id: <20261203-rust_leds-v29-0-dc8a8ccb96d7@posteo.de>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3XU22rcMBAG4FdZfF0HzUgjaXLV9yil6NgYmmxqb
 5aWkHfveEOwFNGbBRt/I2n077xOW1mXsk33p9dpLddlW85P8oD85TSlh/D0s8xLlhcTKiQAMPP
 6sl1+/Cp5mwMTV5ewusqTfP+8lrr8uRX79l2eH5btcl7/3mpf/f72owo1Va5+VnPmYKBqItL+6
 /N5u5TzXS7TXuXKreRWskhvE1AOwMrqzxLUB7UKlG0pKLFFBSBrvDeVBwuHlZ/OgljylCH5WFC
 lwWJrXWdRbM2RwBtw0dFg9WE1dscFLRYhEHOiiBkGaw5rsF/XiDXVRHCFMoEdLLW2X5fEsivsI
 roS47hne1hS0Fm72yonqbnklMc+u8Zq1VknNinLPhltfcHB+tb2695SpRwojIHAqcHyYaXTnd1
 zhUGs3HEJZcgVNrmyfa9wz1U1rEOULUVTBwv/t3C7I1WByXEe+4xNrhx0mcQ9V4ooKkMclBv6j
 Lq13X8B91wVhkrRKh9pyAY2ueK+V7jnymcuJimTox3XbXLF0Ns9VxBAaQfZ+TT2uckV99nAPVd
 ee+20ljtWZbBHrkB9Ou+eK0zINvvgC8XBHrmSkdPvec9V9KnK1DM1kGvt2/sQXMvvFxmkl/dJO
 MWwlTmdHx+Xy/3p6u5khCaSj9/+Ad5Lint9BQAA
X-Change-ID: 20251114-rust_leds-a959f7c2f7f9
To: Nick Dowsett <nick42d@gmail.com>, Lee Jones <lee@kernel.org>, 
 Pavel Machek <pavel@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Dave Ertman <david.m.ertman@intel.com>, Leon Romanovsky <leon@kernel.org>, 
 Miguel Ojeda <ojeda@kernel.org>, Alex Gaynor <alex.gaynor@gmail.com>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Bjorn Helgaas <bhelgaas@google.com>, 
 =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>, 
 Boqun Feng <boqun@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Ira Weiny <iweiny@kernel.org>, Boqun Feng <boqun@kernel.org>
Cc: rust-for-linux@vger.kernel.org, linux-leds@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pci@vger.kernel.org, 
 Markus Probst <markus.probst@posteo.de>
X-Developer-Signature: v=1; a=openpgp-sha256; l=6819;
 i=markus.probst@posteo.de; h=from:subject:message-id;
 bh=Yoq+WGDAdh7WGaVTLGU5r32qhWA97VOrL4HD5w2q6Dw=;
 b=owEBiQJ2/ZANAwAIATR2H/jnrUPSAcsmYgBrEeFWRakhwzlUknlmcgyNa5sPJXjP9dkjpL+3h
 H5jlySyS9aJAk8EAAEIADkWIQSCdBjE9KxY53IwxHM0dh/4561D0gUCaxHhVhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQNHYf+OetQ9LCvw/+P2XFdEsC89q09ZyRmqIWbII5nz9/CIp
 EVaR8KYTHreMuANTAv94jbL2Ir7K2wEVMW5AmnT5q8Ls+ObxmVx+Suz25y477Qi6P5ZX9RGl4zk
 6EJdy6uS1vIKQilBX4Y2nRhXa/3yjv3FGnXk97T8r/tMurT/g/RSvXkHYzhRZcAFK7vvc/J0i0q
 viYW+yMgZrW/2NhdIuzBRaryWf858+c+s0k4Yv/9lGwadqOZI2n7S/ZyBdErmdGMTkwSZzaR6aG
 lhofRPEqagaXdQjsW8uFkHL8R0AgAEhUlOi2xZD5YJpzreZrUI2Jspqwm4hXjnHkfPLMqGCse6F
 4CGIpQ8HCJxZJc3rsnZbLO8gn/N2e57FIXIoyV/19Mt5Q+oEXZ9IglqT2vpg+a/HQOCDrIAxo1c
 fHuHSg4By5JEIDxiWy5uIwzjO8NFOHZ8XNUJfW6aGegJDWgmNV7s5f44AGlmrErbqXtXoV2CYem
 tP8YjA7sxB0MVtO2EwOQIm6MrJ66ZLmFzBwK1V/7WAcnPSqB6QGc4XQbRXSGwRf41UtFcjUaWqF
 wZcWab0Qc0HyglRob0Zo2vrrJMiRj5OOtmzMPUI9ugaHutArOpgGjKtvLExis6F1Ljsi+DHmZjd
 cSERgW62CNDnnYKuO9ldwzSnZ00eL3U98wlbQWaeH9fTiBMmtQ0o=
X-Developer-Key: i=markus.probst@posteo.de; a=openpgp;
 fpr=827418C4F4AC58E77230C47334761FF8E7AD43D2
Autocrypt: addr=markus.probst@posteo.de; prefer-encrypt=mutual;
  keydata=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
  aBeNN4ijKZchBXHPgVx+YtWRHfcm4l8=
OpenPGP: url=https://posteo.de/keys/markus.probst@posteo.de.asc; preference=encrypt

The abstraction is used by
- https://lore.kernel.org/rust-for-linux/20260724-synology_microp_initial-v18-0-fb2f49f10e77@posteo.de/
- https://lore.kernel.org/all/20261122-clevo-laptop-v1-0-881debf4d4b0@gmail.com/
.

The following changes were made:
* add basic led classdev abstractions to register and unregister leds

* add basic led classdev abstractions to register and unregister
  multicolor leds

Changes since v29:
* rebase onto v7.4-rc5
* require CONFIG_LEDS_CLASS=y and CONFIG_LEDS_CLASS_MULTICOLOR=y
* use zerocopy to avoid unsafe transmute
* use transparent struct for MultiColorSubLed, as it is a more idiomatic
  design
* fix invalid intra-doc link, causing rustdoc to fail
* add `MultiColorSubLedBuilder`

Changes since v28:
* fix issues reported by Sashiko:
  - fix documentation typo
* use try_transmute instead of unsafe transmute for Color::try_from

Changes since v27:
* rebase onto v7.4-rc2

Changes since v26:
* use Atomic (Boqun)

Changes since v25:
* fix issues reported by Sashiko:
  * fix vertical import
* add drivers/leds/*.rs to MAINTAINERS file (Kari)
* s/add/Add/ in commit message

Changes since v24:
* remove `LedOps::Bus` (Gary)
* support type-erased `Device` and `MultiColorDevice` types (Gary)
* use `Device` and `MultiColorDevice` as arbitrary self types in
  callbacks. Remove separate `classdev` argument (Gary)
* remove unnecessary imports in doc example

Changes since v23:
* add separate patch for MAINTAINERS file update

Changes since v22:
* readded CStrExt import, because it is imported with `as _` in prelude.
  A `# CONFIG_RUST is not set` sneaked into my .config while
  development, so the compile error was unnoticed.

Changes since v21:
* use 'init for lifetime that is only alive during initialization
* remove unnecessary CStrExt import

Changes since v20:
* resolve Sashiko regressions:
  * fix typo
  * fix fwnode refcount decremented too early

Changes since v19:
* rebase on v7.2-rc1:
  * Add `max_intensity` to `MultiColorSubLed`
* use safer `KBox::pin_slice` instead of `KVec`
  (len might not equal capacity)
* explicitly call `FwNode::dec_ref` instead of dropping a reconstructed
  `ARef<FwNode>`.
* remove direct access to `intensity` and `brightness` fields,
  which may get mutated concurrently by the C side
* fix safety comments pointing to functions from previous revisions

Changes since v18:
* add inlines
* fix invalid documentation
* improve led color duplicate checking

Changes since v17:
* use lifetimes instead of Devres

Changes since v16:
* use for loops for duplicate checking

Changes since v15:
* fix issues reported by Sashiko bot:
  * fix returning error not possible on `brightness_get` callback

Changes since v14:
* fix issues reported by Sashiko bot:
  * add missing inlines
  * add missing Sync trait bound
  * fix vertical import layout for public export of private types
  * fix potential memory leak, if a multicolor led device with over
    `u32::MAX` subleds is registered
* remove default_trigger option
* fix missing CAST doc

Changes since v13:
* rebased onto v7.1-rc1

Changes since v12:
* add `led::DeviceBuilder::name()` and `DeviceBuilderState'
* add `led::Color::as_c_str`

Changes since v11:
* use `led::DeviceBuilder` instead of `led::InitData`
* use static_assert instead of const { assert!(...) }
* restructured patches to avoid moving `led::Device` from
  rust/kernel/led.rs to rust/kernel/led/normal.rs in the 2. patch

Changes since v10:
* allow in-place initialization of `LedOps`
* run rustfmt for code inside `try_pin_init!`

Changes since v9:
* add missing periods in documentation
* duplicate `led::Device` and `led::Adapter` instead of using a complex
  trait
* fix imports not using prelude
* adapt to CStr change
* documented `led::Color::Multi` and `led::Color::Rgb`

Changes since v8:
* accept `Option<ARef<Fwnode>>` in `led::InitData::fwnode()`
* make functions in `MultiColorSubLed` const
* drop the "rust: Add trait to convert a device reference to a bus
  device reference" patch, as it has been picked into driver-core

Changes since v7:
* adjusted import style
* added classdev parameter to callback functions in `LedOps`
* implement `led::Color`
* extend `led::InitData` with
  - initial_brightness
  - default_trigger
  - default_color
* split generic and normal led classdev abstractions up (see patch 3/4)
* add multicolor led class device abstractions (see patch 4/4)
* added MAINTAINERS entry

Changes since v6:
* fixed typos
* improved documentation

Changes since v5:
* rename `IntoBusDevice` trait into `AsBusDevice`
* fix documentation about `LedOps::BLOCKING`
* removed dependency on i2c bindings
* added `AsBusDevice` implementation for `platform::Device`
* removed `device::Device` fallback implementation
* document that `AsBusDevice` must not be used by drivers and is
  intended for bus and class device abstractions only.

Changes since v4:
* add abstraction to convert a device reference to a bus device
  reference
* require the bus device as parent device and provide it in class device
  callbacks
* remove Pin<Vec<_>> abstraction (as not relevant for the led
  abstractions)
* fixed formatting in `led::Device::new`
* fixed `LedOps::BLOCKING` did the inverse effect

Changes since v3:
* fixed kunit tests failing because of example in documentation

Changes since v2:
* return `Devres` on `led::Device` creation
* replace KBox<T> with T in struct definition
* increment and decrement reference-count of fwnode
* make a device parent mandatory for led classdev creation
* rename `led::Handler` to `led::LedOps`
* add optional `brightness_get` function to `led::LedOps`
* use `#[vtable]` instead of `const BLINK: bool`
* use `Opaque::cast_from` instead of casting a pointer
* improve documentation
* improve support for older rust versions
* use `&Device<Bound>` for parent

Changes since v1:
* fixed typos noticed by Onur Özkan

Signed-off-by: Markus Probst <markus.probst@posteo.de>
---
Markus Probst (4):
      rust: leds: Add basic led classdev abstractions
      rust: leds: Add Mode trait
      rust: leds: Add multicolor classdev abstractions
      MAINTAINERS: rust: leds: Add rust abstraction entry

 MAINTAINERS                     |   9 +
 rust/bindings/bindings_helper.h |   1 +
 rust/kernel/led.rs              | 312 ++++++++++++++++++++++++++
 rust/kernel/led/multicolor.rs   | 478 ++++++++++++++++++++++++++++++++++++++++
 rust/kernel/led/normal.rs       | 230 +++++++++++++++++++
 rust/kernel/lib.rs              |   2 +
 6 files changed, 1032 insertions(+)
---
base-commit: c8cbaa094f4f7cc4e4d5a1e3ea7be5dfb362dcbb
change-id: 20251114-rust_leds-a959f7c2f7f9

